// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ImageKit",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v14),
        .macOS(.v11),
        .tvOS(.v14),
        .watchOS(.v7),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "ImageKit",
            targets: ["ImageKit"]),
    ],
    dependencies: [
        .package(path: "../DesignSystemKit"),
        .package(path: "../GlassKit")
    ],
    targets: [
        .target(
            name: "ImageKit",
            dependencies: [
                "DesignSystemKit",
                "GlassKit"
            ],
            path: "Sources/ImageKit"),
    ]
)
