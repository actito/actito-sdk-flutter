// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "actito_in_app_messaging",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        // If the plugin name contains "_", replace with "-" for the library name.
        .library(name: "actito-in-app-messaging", targets: ["actito_in_app_messaging"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/Actito/actito-sdk-ios.git", from: "5.3.0"),
    ],
    targets: [
        .target(
            name: "actito_in_app_messaging",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "ActitoKit", package: "actito-sdk-ios", condition: nil),
                .product(name: "ActitoInAppMessagingKit", package: "actito-sdk-ios", condition: nil),
            ],
        ),
    ]
)
