import AdventOfCodeKit
import ArgumentParser
import Solutions

@main
struct AOC: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "aoc",
        abstract: "Run Advent of Code solutions.",
        subcommands: [Run.self],
        defaultSubcommand: Run.self
    )
}

extension AOC {
    struct Run: ParsableCommand {
        static let configuration = CommandConfiguration(
            commandName: "run",
            abstract: "Run one day (--day) or all days (--all)."
        )

        @Option(name: .shortAndLong, help: "The day to run.")
        var day: Int?

        @Option(name: .shortAndLong, help: "The part to run (1 or 2). Defaults to both.")
        var part: Int?

        @Flag(name: .shortAndLong, help: "Run all days.")
        var all = false

        func validate() throws {
            guard all != (day != nil) else {
                throw ValidationError("Specify either --day <n> or --all.")
            }
            if all, part != nil {
                throw ValidationError("--part can only be used with --day.")
            }
            if let part, Part(rawValue: part) == nil {
                throw ValidationError("--part must be 1 or 2.")
            }
        }

        func run() throws {
            let parts = part.flatMap(Part.init(rawValue:)).map { [$0] } ?? Part.allCases
            var days = try AllDays.days()
            if let day {
                days = days.filter { $0.number == day }
                guard !days.isEmpty else { throw ValidationError("No solution for day \(day).") }
            }
            days.flatMap { $0.reports(parts: parts) }.forEach { print($0) }
        }
    }
}
