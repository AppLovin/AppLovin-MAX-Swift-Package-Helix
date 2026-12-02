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
        .package(url: "https://github.com/VoodooADN/ios-sdk-swiftpackage.git", exact: "4.31.0")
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
            url: "https://artifacts.applovin.com/ios/com/applovin/mediation/helix-adapter/AppLovinMediationHelixAdapter-4.31.0.2.zip",
            checksum: "5bb791054ba10eeb3519af35120831af94ef2fc70d4c3c62e5d6ec3926957ecb"
        )
    ]
)
