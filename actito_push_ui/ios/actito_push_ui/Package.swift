// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "actito_push_ui",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        // If the plugin name contains "_", replace with "-" for the library name.
        .library(name: "actito-push-ui", targets: ["actito_push_ui"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/Actito/actito-sdk-ios.git", from: "5.3.0"),
    ],
    targets: [
        .target(
            name: "actito_push_ui",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "ActitoKit", package: "actito-sdk-ios", condition: nil),
                .product(name: "ActitoPushUIKit", package: "actito-sdk-ios", condition: nil),
            ],
        ),
    ]
)
