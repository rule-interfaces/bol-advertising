// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "bol-advertising",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Bol Advertising", targets: ["Bol Advertising"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bol-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "Bol Advertising",
            dependencies: [
                .product(name: "Bol", package: "bol-publications")
            ]
        )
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
