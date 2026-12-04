// swift-tools-version: 6.0

import PackageDescription

// Swift Package Manager manifest for React Native's SwiftPM autolinking
// (React Native 0.87 and later). CocoaPods apps keep using
// gr4vy-embed-react-native.podspec.
//
// React Native links this package through the symlink
// <app>/build/generated/autolinking/libs/Gr4vyEmbedReactNative, and SwiftPM
// resolves the relative React Native package paths below from there.
//
// SwiftPM cannot compile Swift and Objective-C in one target, so the sources
// are split:
// - `gr4vy_embed_react_native`: the Swift sources. The module name matches the
//   CocoaPods module.
// - `Gr4vyEmbedReactNative`: the Objective-C bridge (RCT_EXTERN_MODULE).

let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
]

let package = Package(
    name: "Gr4vyEmbedReactNative",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "Gr4vyEmbedReactNative",
            targets: ["Gr4vyEmbedReactNative", "gr4vy_embed_react_native"]
        ),
    ],
    dependencies: [
        // Keep in step with the spm_dependency in gr4vy-embed-react-native.podspec.
        .package(url: "https://github.com/gr4vy/gr4vy-ios", exact: "2.11.1"),
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
    ],
    targets: [
        .target(
            name: "gr4vy_embed_react_native",
            dependencies: [
                .product(name: "gr4vy-ios", package: "gr4vy-ios"),
            ] + reactHeaders,
            path: ".",
            exclude: [
                "EmbedReactNative.m",
                "include",
                "EmbedReactNative-Bridging-Header.h",
                "EmbedReactNative.xcodeproj",
            ],
            sources: ["EmbedReactNative.swift", "EmbedReactNativeEvents.swift"],
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
        .target(
            name: "Gr4vyEmbedReactNative",
            dependencies: ["gr4vy_embed_react_native"] + reactHeaders,
            path: ".",
            exclude: [
                "EmbedReactNative.swift",
                "EmbedReactNativeEvents.swift",
                "EmbedReactNative-Bridging-Header.h",
                "EmbedReactNative.xcodeproj",
            ],
            sources: ["EmbedReactNative.m"],
            publicHeadersPath: "include"
        ),
    ]
)
