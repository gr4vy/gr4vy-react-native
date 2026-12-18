# Changelog

What changed in each release of the Gr4vy Embed SDK for React Native. The Release workflow publishes a version's section as its GitHub release notes, and the [docs](https://docs.gr4vy.com/updates/react-native) show them. Add the section in the PR that bumps the version: see [RELEASE.md](RELEASE.md).

Each section uses some of these headings, in this order: `Breaking changes`, `Added`, `Changed`, `Fixed`. Every entry is a list item, written for a merchant's developer. Links may only go to `github.com/gr4vy` or `docs.gr4vy.com`.

## 3.1.1 - 2026-12-04

### Added

- On React Native 0.87 and later, you can link the SDK with React Native's Swift Package Manager mode instead of CocoaPods. The package ships its own `ios/Package.swift`, which autolinking finds as `Gr4vyEmbedReactNative`, with gr4vy-ios 2.11.1. See [iOS: Swift Package Manager](https://github.com/gr4vy/gr4vy-react-native#ios-swift-package-manager).

### Changed

- With CocoaPods on React Native 0.88, a clean build fails with `gr4vy_embed_react_native.modulemap not found`. This is a React Native 0.88 issue, fixed in 0.89. The README gives a `Podfile` workaround: see [iOS: CocoaPods](https://github.com/gr4vy/gr4vy-react-native#ios-cocoapods).

### Fixed

- `EmbedReactNativeEventEmitter.addListener('onEvent', ...)` now types the listener's argument as `Gr4vyEvent`. A listener typed `(event: Gr4vyEvent) => void` compiles again on React Native 0.88. There is no runtime change.

## 3.0.0 - 2026-12-04

### Breaking changes

- The SDK needs React Native 0.75 or later. On an older version, `pod install` fails with an error that names this requirement.
- The minimum iOS deployment target is now 15.0 (was 14.0). Set your app's deployment target to 15.0 or later.
- On iOS, the SDK now gets gr4vy-ios 2.11.1 from Swift Package Manager instead of CocoaPods. Run `pod install` after you upgrade. You don't need `use_frameworks!`, and you can ignore the warning about Swift packages with static linking. See [Upgrading from 2.x](https://github.com/gr4vy/gr4vy-react-native#upgrading-from-2x).

### Changed

- On Android, the SDK now gets gr4vy-android 2.2.1 from Maven Central (`com.gr4vy:gr4vy-android`) instead of JitPack. You can remove the JitPack repository from your app if nothing else uses it.

## 2.6.0 - 2026-09-14

### Fixed

- On Android, the `transactionFailed` event now arrives as soon as the transaction fails. Before, it arrived only after the buyer closed the error screen, which could take a long time. If your app reacts to `transactionFailed`, the payment sheet may still show its error screen at that moment.
- On Android, `transactionFailed` now includes `transactionId` and `paymentMethodId`. Before, they were always `null`.

## 2.5.0 - 2026-07-20

### Added

- `showPaymentSheet` takes an optional `approvalExpiresAt`, a date and time string (ISO 8601 recommended) that sets when the transaction approval expires.

### Changed

- The SDK now uses gr4vy-ios 2.10.0 and gr4vy-android 2.1.0.
- On Android, the SDK now depends on `com.fasterxml.jackson.core:jackson-databind` 2.22.1 (was 2.14.3). If your app pins an older version, Gradle may resolve a different one.

## 2.4.0 - 2026-07-09

### Fixed

- On Android, `store: true` now stores the payment method. Before, the value reached the payment sheet as text, so the payment method was not stored. The SDK now uses gr4vy-android 2.0.0.

## 2.3.0 - 2026-06-02

### Breaking changes

- The package now declares Node.js 20 or later in `engines` (was 18). Yarn 1 refuses to install it on an older Node.js unless you pass `--ignore-engines`.

### Added

- `showPaymentSheet` takes an optional `excludedMethods`, a list of payment methods to leave out of the payment sheet.

### Changed

- The SDK now uses gr4vy-ios 2.9.0 and gr4vy-android 1.14.0.

## 2.2.1 - 2026-02-02

### Changed

- On Android, the SDK now uses gr4vy-android 1.13.2.

## 2.2.0 - 2026-01-27

### Added

- `showPaymentSheet` takes an optional `installmentCount`, the number of installments the buyer must make.

### Changed

- The SDK now uses gr4vy-ios 2.8.0 and gr4vy-android 1.13.1.

## 2.1.1 - 2025-12-16

### Fixed

- On iOS, `connectionOptions` now accepts any value in the nested objects, such as numbers, booleans and objects. Before, only string values reached the payment sheet.

## 2.1.0 - 2025-07-15

### Breaking changes

- `Gr4vyEvent` has a new event, `cardDetailsChanged`, and its `data` type now includes `Gr4vyCardDetailsChanged`. If your code has an exhaustive check over `Gr4vyEvent['name']`, add a case for it, or TypeScript fails. Your `onEvent` listener now also receives events while the payment sheet is open.

### Added

- The `cardDetailsChanged` event tells you when the card BIN changes in the form. Its `data` has the `bin`, `scheme` and `cardType` of the card the buyer enters.

### Changed

- The SDK now uses gr4vy-ios 2.7.0 and gr4vy-android 1.12.0.

## 2.0.2 - 2025-03-12

### Added

- Cart items take an optional `sellerCountry`.

### Changed

- The SDK now uses gr4vy-ios 2.4.4 and gr4vy-android 1.11.3.

## 2.0.1 - 2025-02-18

### Added

- `store` accepts `'preselect'`, which selects the option to store the payment method by default. Like the other `store` values, it needs a `buyerId` or `buyerExternalIdentifier`.

### Changed

- The SDK now uses gr4vy-ios 2.4.3 and gr4vy-android 1.11.2.

## 2.0.0 - 2025-01-07

### Breaking changes

- The package now declares Node.js 18 or later in `engines` (was 16). Yarn 1 refuses to install it on an older Node.js unless you pass `--ignore-engines`.

### Changed

- The package is now built and tested with React Native 0.76. The SDK's code doesn't change.

## Older releases

Older releases are on [GitHub](https://github.com/gr4vy/gr4vy-react-native/releases).
