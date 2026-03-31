// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ImageKit",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v14),
        .macOS(.v11),
        .tvOS(.v14),
        .watchOS(.v7)
    ],
    products: [
        .library(
            name: "ImageKit",
            targets: ["ImageKit"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "ImageKit",
            dependencies: [],
            path: "Sources/ImageKit"),
        .testTarget(
            name: "ImageKitTests",
            dependencies: ["ImageKit"],
            path: "Tests/ImageKitTests"),
    ]
)
