#!/usr/bin/env bash
# Builds a new React Native app for iOS with this package installed from its
# npm tarball, to check a React Native version the example app does not use.
#
#   scripts/compat-ios.sh <react-native version> <cocoapods|spm> <cli version>
#
# The React Native version can also be `latest`: the newest release at least
# 3 days old.
#
# Run it after `pnpm install` in the repo root.
set -euo pipefail

rn_version=$1
integration=$2
cli_version=$3

root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)

# The new app has no lockfile. Like pnpm and Renovate in this repo, install
# only npm releases at least 3 days old, so a hijacked release can be caught
# first. Applies to every npm and npx call below.
export npm_config_min_release_age=3

if [ "$rn_version" = latest ]; then
  # npm view ignores min-release-age, so let npm install pick the version.
  rn_version=$(cd "$(mktemp -d)" && npm init -y >/dev/null &&
    npm install react-native@latest --save-exact --package-lock-only --ignore-scripts >/dev/null &&
    npm pkg get dependencies.react-native | tr -d '"')
  echo "React Native latest, at least 3 days old, is $rn_version."
fi

(cd "$root" && npm pack --pack-destination "$work" >/dev/null)
cd "$work"
npx -y "@react-native-community/cli@$cli_version" init Compat \
  --version "$rn_version" --skip-git-init --install-pods false --pm npm
cd Compat
npm install "$work"/gr4vy-embed-react-native-*.tgz
# Ruby 3.4 and later no longer bundle nkf, which CocoaPods needs.
echo "gem 'nkf'" >> Gemfile
bundle install

case $integration in
  cocoapods)
    # The SDK needs iOS 15.0 in the Podfile and the app, as the README tells
    # merchants. React Native 0.83 and later already need 15.1.
    sed -i '' "s/^platform :ios, min_ios_version_supported/platform :ios, '15.1'/" ios/Podfile
    sed -i '' 's/IPHONEOS_DEPLOYMENT_TARGET = 1[0-4]\.[0-9]*;/IPHONEOS_DEPLOYMENT_TARGET = 15.1;/' \
      ios/Compat.xcodeproj/project.pbxproj
    # Templates before React Native 0.77 have no Swift code in the app, so
    # Xcode does not link the Swift libraries the SDK needs. The README tells
    # merchants to add an empty Swift file, as this does.
    if ! ls ios/Compat/*.swift >/dev/null 2>&1; then
      touch ios/Compat/Empty.swift
      bundle exec ruby -e '
        require "xcodeproj"
        project = Xcodeproj::Project.open("ios/Compat.xcodeproj")
        target = project.targets.find { |t| t.name == "Compat" }
        file = project.main_group.find_subpath("Compat", true).new_file("Compat/Empty.swift")
        target.add_file_references([file])
        target.build_configurations.each { |c| c.build_settings["SWIFT_VERSION"] ||= "5.0" }
        project.save'
    fi
    (cd ios && bundle exec pod install)
    xcodebuild build -quiet -workspace ios/Compat.xcworkspace -scheme Compat \
      -configuration Debug -destination 'generic/platform=iOS Simulator' \
      CODE_SIGNING_ALLOWED=NO
    ;;
  spm)
    bundle exec npx react-native spm add --deintegrate --yes
    xcodebuild build -quiet -project ios/Compat.xcodeproj -scheme Compat \
      -configuration Debug -destination 'generic/platform=iOS Simulator' \
      CODE_SIGNING_ALLOWED=NO
    ;;
  *)
    echo "Unknown integration: $integration" >&2
    exit 1
    ;;
esac

echo "Built a React Native $rn_version app with $integration."
