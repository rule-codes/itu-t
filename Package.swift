// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "itu-t",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ITU T", targets: ["ITU T"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/itu-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "ITU T",
            dependencies: [
                .product(name: "ITU", package: "itu-publications")
            ]
        ),
        .testTarget(
            name: "ITU T Tests",
            dependencies: [.target(name: "ITU T")]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
