// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "AdventOfCode",
    targets: [
        // The main runner of the app
        .executableTarget(
            name: "AdventOfCode",
            dependencies: [
                "AdventOfCodeKit",
                "Solutions"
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
                .copy("Resources/Example/day1_example.txt"),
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
