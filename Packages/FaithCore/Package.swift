// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FaithCore",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(name: "FaithCore", targets: ["FaithCore"])
    ],
    targets: [
        .target(
            name: "FaithCore",
            path: "Sources/FaithCore"
        ),
        .testTarget(
            name: "FaithCoreTests",
            dependencies: ["FaithCore"],
            path: "Tests/FaithCoreTests"
        )
    ]
)
