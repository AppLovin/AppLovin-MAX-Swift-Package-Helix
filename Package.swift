// swift-tools-version: 5.6
// The swift-tools-version declares the minimum version of Swift required to build this package.
//  Copyright © 2026 AppLovin. All rights reserved.

import PackageDescription

let package = Package(
    name: "AppLovinMediationHelixAdapter",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "AppLovinMediationHelixAdapter",
            targets: ["AppLovinMediationHelixAdapterTarget"]),
    ],
    dependencies: [
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", from: "13.0.0"),
        .package(url: "https://github.com/VoodooADN/ios-sdk-swiftpackage.git", exact: "4.31.1")
    ],
    targets: [
        .target(
            name: "AppLovinMediationHelixAdapterTarget",
            dependencies: [
                .target(name: "AppLovinMediationHelixAdapter"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
                .product(name: "VoodooAdn", package: "ios-sdk-swiftpackage"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "AppLovinMediationHelixAdapter",
            url: "https://artifacts.applovin.com/ios/com/applovin/mediation/helix-adapter/AppLovinMediationHelixAdapter-4.31.1.0.zip",
            checksum: "4bf0bf9b2524d4a5eac5c48f25a3278dcf5ecaa9d21aa5938054d6f77e228e90"
        )
    ]
)
