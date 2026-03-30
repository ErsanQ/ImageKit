// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ImageKit",
    platforms: [
        .iOS(.v14),
        .macOS(.v11)
    ],
    products: [
        .library(name: "ImageKit", targets: ["ImageKit"])
    ],
    dependencies: [
        .package(path: "../DesignSystemKit"),
        .package(path: "../HapticKit"),
        .package(path: "../SkeletonUI"),
        .package(path: "../GlassKit")
    ],
    targets: [
        .target(
            name: "ImageKit",
            dependencies: [
                "DesignSystemKit",
                "HapticKit",
                "SkeletonUI",
                "GlassKit"
            ]
        )
    ]
)
