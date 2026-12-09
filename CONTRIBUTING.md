# Contributing

## Development workflow

The project uses [pnpm](https://pnpm.io/). Enable it with `corepack enable`, or install the version in `package.json`'s `packageManager` field. Then run `pnpm bootstrap` in the root directory to install the dependencies of the library and the example app, and the example app's pods:

```sh
pnpm bootstrap
```

After that, `pnpm install` installs the dependencies of both. The library and the example app each have their own lockfile, `pnpm-lock.yaml` and `example/pnpm-lock.yaml`.

While developing, you can run the [example app](/example/) to test your changes. Any changes you make in your library's JavaScript code will be reflected in the example app without a rebuild. If you change any native code, then you'll need to rebuild the example app.

To start the packager:

```sh
pnpm example start
```

To run the example app on Android:

```sh
pnpm example android
```

To run the example app on iOS:

```sh
pnpm example ios
```

To see the actual payment options on checkout, the [embed-ui](https://github.com/gr4vy/embed-ui) app needs to be running. By default, `embed.sandbox.spider.gr4vy.app` will be used, but you can set the `GR4VY_ID` environment variable to something else to use a different instance. To use your local running instance of `embed-ui`, set `GR4VY_ID` to `dev` and use our internal [dev HTTPS proxy](https://github.com/gr4vy/dev-https-proxy). Make sure the generated certificates are installed on your simulator by following these instructions https://github.com/gr4vy/dev-https-proxy?tab=readme-ov-file#installing-certificates-on-ios-simulator.

You can install the certificates the same way when running the app on your device (vs simulator), although in that case you'll also need to update your hosts file to use your computer's IP address instead of `127.0.0.1`. Then, on your device, make sure to use a manual DNS set to that specific IP. This way your device will use the host's IP to resolve `embed.sandbox.dev.gr4vy.app`.

### Using a local unreleased version of `gr4vy-ios` or `gr4vy-android`

If you want to use a local unreleased version of `gr4vy-ios` or `gr4vy-android` while testing with the example app, follow these steps:

<details>
<summary>iOS</summary>

1. Clone the `gr4vy-ios` repository locally
2. Open `example/ios/EmbedReactNativeExample.xcworkspace` in Xcode.
3. Drag the `gr4vy-ios` folder into the project navigator. Xcode then uses the local package instead of the `gr4vy-ios` package from GitHub.
4. Remove the folder from the navigator when you are done.

</details>

<details>
<summary>Android</summary>

https://stackoverflow.com/questions/61806859/linking-an-android-library-that-is-on-local-machine/68887793#68887793

1. Build `aar` by running `./gradlew assembleRelease` from inside the `gr4vy-android` local project
2. In Android Studio, in the example app project, go to: File > Project Structure > Dependencies.
3. In: Modules > app > Declared Dependencies, click '+' and select 'Jar Dependency'. (Even though you are trying to use an .aar file, you still select 'Jar Dependency').
4. In the 'Add Jar/Aar Dependency' popup dialog
   a. in step 1 enter the path to your .aar file on your local drive, and
   b. in step 2 select 'implementation'

If everything worked out, your `build.gradle` should have a line in the dependencies that looks like:

```
dependencies {
    ...
    implementation files('../../../MyFolder/MyLibraryFile.aar')
}
```

or just add it directly in `build.gradle`:

```
dependencies {
    ...
    implementation files('/path/to/gr4vy-android/GravySDK/build/outputs/aar/GravySDK-release.aar')
}
```

</details>

Make sure your code passes TypeScript and ESLint. Run the following to verify:

```sh
pnpm typecheck
pnpm lint
```

To fix formatting errors, run the following:

```sh
pnpm lint --fix
```

To edit the Objective-C or Swift files, open `example/ios/EmbedReactNativeExample.xcworkspace` in XCode and find the source files at `Pods > Development Pods > @gr4vy/embed-react-native`.

To edit the Java or Kotlin files, open `example/android` in Android studio and find the source files at `gr4vy-embed-react-native` under `Android`.

### Commit message convention

The GitHub release notes list the PR titles, so make each title human readable and meaningful. Try to avoid using ticket numbers or meta information - instead describe the value the change brings.

### Linting

[ESLint](https://eslint.org/), [Prettier](https://prettier.io/), [TypeScript](https://www.typescriptlang.org/)

We use [TypeScript](https://www.typescriptlang.org/) for type checking, [ESLint](https://eslint.org/) with [Prettier](https://prettier.io/) for linting and formatting the code.

Our pre-commit hooks verify that the linter pass when committing.

### Releasing

See [RELEASE.md](RELEASE.md). A merge to `main` that changes the version in `package.json` starts a release.

### Scripts

The `package.json` file contains various scripts for common tasks:

- `pnpm bootstrap`: setup project by installing all dependencies and pods.
- `pnpm typecheck`: type-check files with TypeScript.
- `pnpm lint`: lint files with ESLint.
- `pnpm example start`: start the Metro server for the example app.
- `pnpm example android`: run the example app on Android.
- `pnpm example ios`: run the example app on iOS.

### Sending a pull request

> **Working on your first pull request?** You can learn how from this _free_ series: [How to Contribute to an Open Source Project on GitHub](https://app.egghead.io/playlists/how-to-contribute-to-an-open-source-project-on-github).

When you're sending a pull request:

- Prefer small pull requests focused on one change.
- Verify that linters are passing.
- Review the documentation to make sure it looks good.
- Follow the pull request template when opening a pull request.
- For pull requests that change the API or implementation, discuss with maintainers first by opening an issue.

### Project upgrades

Start by checking https://react-native-community.github.io/upgrade-helper/ for the canonical diff between versions. Most of the changes will need to be applied to the example app under `example/`, but occasionally you might have to upgrade dependencies in the root which are needed to build the npm package. To build the npm package, we use [react-native-builder-bob](https://github.com/callstack/react-native-builder-bob) which version must be compatible with the metro version (can be checked in their docs / changelog).

You'd often bump into issues when building the project with a new version of Xcode. React Native ships before new Xcode versions exist, so expect C++ build issues (Folly, fmt, Hermes) with bleeding-edge Xcode, for which there are usually workarounds while waiting for the RN team to fix.

It's also important to clean the project when testing upgrades. These are useful clean commands that can be ran from the root:

- `pnpm clean`, deletes the android/ios build folders
- `rm -rf  Pods`, if you have issues with stale pods. Run `pnpm example pods` to regenerate them
- `rm -rf ~/Library/Developer/Xcode/DerivedData/EmbedReactNativeExample-*`, clears Xcode's derived data for the example app

Also, after major Node.js upgrades, make sure `example/ios/.xcode.env` points to the correct node version. If `$(command -v node)` doesn't work, you can override with a `.xcode.env.local` and use an absolute path:

`export NODE_BINARY=~/.nvm/versions/node/v22.22.1/bin/node`

To test the upgrades, as usual, first run `pnpm example start` and `pnpm example ios` / `pnpm example android`. Refer to the Embed guide on Confluence for details.

### SDK upgrades

From time to time a new version of the iOS and/or the Android SDKs will be published. To upgrade the version used by this library, do the following:

- for iOS, open the `gr4vy-embed-react-native.podspec` file and bump the version in the `spm_dependency` block (`version: "X.X.X"`). Check that it matches a [gr4vy-ios release](https://github.com/gr4vy/gr4vy-ios/releases). Then, run `pod install` in `example/ios`
- for Android, open the `android/build.gradle` file and bump the version number in `implementation "com.gr4vy:gr4vy-android:X.X.X"`. Check that it is on [Maven Central](https://central.sonatype.com/artifact/com.gr4vy/gr4vy-android)
- Check that everything still builds and works fine with the example app
