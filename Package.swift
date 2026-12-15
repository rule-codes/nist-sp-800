// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "nist-sp-800",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "NIST SP 800", targets: ["NIST SP 800"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/nist-sp", branch: "main")
    ],
    targets: [
        .target(
            name: "NIST SP 800",
            dependencies: [
                .product(name: "NIST SP", package: "nist-sp")
            ]
        ),
        .testTarget(
            name: "NIST SP 800 Tests",
            dependencies: [.target(name: "NIST SP 800")]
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
