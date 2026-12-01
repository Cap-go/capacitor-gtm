// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorGtm",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorGtm",
            targets: ["GoogleTagManagerPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/googleanalytics/google-tag-manager-ios-sdk.git", exact: "9.3.0")
    ],
    targets: [
        .target(
            name: "GoogleTagManagerPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "GoogleTagManager", package: "google-tag-manager-ios-sdk")
            ],
            path: "ios/Sources/GoogleTagManagerPlugin"),
        .testTarget(
            name: "GoogleTagManagerPluginTests",
            dependencies: ["GoogleTagManagerPlugin"],
            path: "ios/Tests/GoogleTagManagerPluginTests")
    ]
)
