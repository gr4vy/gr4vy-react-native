#!/usr/bin/env bash
# Converts the example app from CocoaPods to React Native's Swift Package
# Manager mode. Run it from example/ after `yarn install`. It changes
# ios/EmbedReactNativeExample.xcodeproj; `git checkout ios && git clean -fd ios` goes
# back to CocoaPods.
set -euo pipefail

cd "$(dirname "$0")/.."

# `spm scaffold` refuses a CocoaPods-integrated project, so deintegrate first.
bundle exec pod deintegrate ios/EmbedReactNativeExample.xcodeproj

# Async Storage and Device Info ship no Package.swift. React Native generates
# one from each podspec, but the generated public headers path holds both an
# umbrella header and an .xcodeproj folder, and SwiftPM rejects that layout.
npx react-native spm scaffold --yes
sed -i '' 's|publicHeadersPath: "ios",|publicHeadersPath: ".",|' \
  node_modules/@react-native-async-storage/async-storage/Package.swift
sed -i '' 's|publicHeadersPath: "ios",|publicHeadersPath: "ios/RNDeviceInfo",|' \
  node_modules/react-native-device-info/Package.swift

# Keep ios/Podfile: @react-native-community/cli finds the iOS project through
# it, and the build's SPM sync step needs that. Nothing runs `pod install`.
npx react-native spm add --yes
