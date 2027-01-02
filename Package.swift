// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "swiftui-extensions",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "SwiftUI Extensions", targets: ["SwiftUI Extensions"]),
        .library(name: "SwiftUI Extensions Core Graphics", targets: ["SwiftUI Extensions Core Graphics"]),
        .library(name: "SwiftUI Extensions Foundation Integration", targets: ["SwiftUI Extensions Foundation Integration"]),
    ],
    dependencies: [.package(url: "https://github.com/rule-codes/byte", branch: "main"), .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main")],
    targets: [
        .target(name: "SwiftUI Extensions"),
        .target(name: "SwiftUI Extensions Core Graphics", dependencies: [.target(name: "SwiftUI Extensions"), .product(name: "Byte", package: "byte")]),
        .target(name: "SwiftUI Extensions Foundation Integration", dependencies: [.target(name: "SwiftUI Extensions")]),
        .testTarget(
            name: "SwiftUI Extensions Tests",
            dependencies: [
                .target(name: "SwiftUI Extensions"),
                .target(name: "SwiftUI Extensions Core Graphics"),
                .target(name: "SwiftUI Extensions Foundation Integration"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            swiftSettings: [.defaultIsolation(MainActor.self)]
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
