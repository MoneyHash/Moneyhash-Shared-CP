// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MoneyHashSharedCP",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "MoneyHashShared",
            targets: ["MoneyHashShared"]
        )
    ],
    targets: [
        // Cross-platform (Flutter / React Native) build of MoneyHashShared: the
        // `MoneyHashShared-cocoapods.xcframework.zip` asset of the mobile-one release.
        .binaryTarget(
            name: "MoneyHashShared",
            url: "https://github.com/MoneyHash/Moneyhash-Shared-CP/releases/download/4.2.5/MoneyHashShared.xcframework.zip",
            checksum: "77f9b9fcf4ca57c048af4e7e73b97de6e76c6b85a1167a418829978561f3d097"
        )
    ]
)
