// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "EspeakNG",
    platforms: [
        .macOS(.v10_15),
        .iOS(.v13),
        .tvOS(.v13),
        .watchOS(.v6)
    ],
    products: [
        // Library product for espeak-ng
        .library(
            name: "EspeakNG",
            targets: ["EspeakNG"]),
    ],
    dependencies: [
        // Dependency on the espeak Swift package
        .package(url: "https://github.com/intrusive-memory/espeak-ng", branch: "main")
    ],
    targets: [
        // System library target for espeak-ng
        .systemLibrary(
            name: "CEspeakNG",
            pkgConfig: "espeak-ng",
            providers: [
                .brew(["espeak-ng"]),
                .apt(["libespeak-ng-dev"])
            ]),

        // Swift wrapper target
        .target(
            name: "EspeakNG",
            dependencies: [
                "CEspeakNG",
                .product(name: "Espeak", package: "espeak")
            ],
            path: "Sources/EspeakNG"),

        // Test target
        .testTarget(
            name: "EspeakNGTests",
            dependencies: ["EspeakNG"],
            path: "Tests/EspeakNGTests"),
    ]
)
