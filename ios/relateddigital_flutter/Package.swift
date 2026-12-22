// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "relateddigital_flutter",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "relateddigital-flutter", targets: ["relateddigital_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // Keep these versions in sync with relateddigital_flutter.podspec.
        .package(url: "https://github.com/relateddigital/visilabs-ios.git", exact: "4.5.8"),
        // 2.8.8 is the first version that finds the carousel XIBs when built with SPM.
        .package(url: "https://github.com/relateddigital/euromessage-ios.git", exact: "2.8.8"),
    ],
    targets: [
        .target(
            name: "relateddigital_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "VisilabsIOS", package: "visilabs-ios"),
                .product(name: "Euromsg", package: "euromessage-ios"),
            ]
        )
    ]
)
