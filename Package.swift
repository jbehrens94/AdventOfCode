// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "AdventOfCode",
    platforms: [.macOS(.v26)],
    products: [
        .executable(name: "aoc", targets: ["AdventOfCode"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.5.0"),
    ],
    targets: [
        // The main runner of the app
        .executableTarget(
            name: "AdventOfCode",
            dependencies: [
                "AdventOfCodeKit",
                "Solutions",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),

        // Shared code + setup
        .target(name: "AdventOfCodeKit"),

        // Solutions
        .target(
            name: "Solutions",
            dependencies: [
                "AdventOfCodeKit"
            ],
            resources: [
                .copy("Resources/Input/day1.txt"),
                .copy("Resources/Input/day2.txt"),
                .copy("Resources/Input/day3.txt"),
                .copy("Resources/Input/day4.txt"),
                .copy("Resources/Input/day5.txt"),
                .copy("Resources/Example/day1_example.txt"),
                .copy("Resources/Example/day2_part1_example.txt"),
                .copy("Resources/Example/day2_part2_example.txt"),
                .copy("Resources/Example/day3_part1_example.txt"),
                .copy("Resources/Example/day3_part2_example.txt"),
                .copy("Resources/Example/day4_part1_example.txt"),
                .copy("Resources/Example/day4_part2_example.txt"),
                .copy("Resources/Example/day5_part1_example.txt"),
                .copy("Resources/Example/day5_part2_example.txt"),
            ],
        ),

        // Testing the solutions against example inputs
        .testTarget(
            name: "SolutionsTests",
            dependencies: ["AdventOfCodeKit", "Solutions"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
