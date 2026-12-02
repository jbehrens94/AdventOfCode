import AdventOfCodeKit
import Foundation

public struct Day2: Day {
    public var solutions: [Part: any Executable]

    public init(source: Source = .puzzle) throws(AdventError) {
        let input = try Self.parse(Self.input(for: source))

        self.solutions = [
            .one: Solution(input: input),
            .two: PartTwo(input: input)
        ]
    }

    private static func parse(_ contents: String) throws(AdventError) -> [Waypoint] {
        let waypoints = contents
            .map { $0 }
            .compactMap(map(_:))

        return waypoints
    }

    private static func map(_ character: Character) -> Waypoint? {
        switch character {
        case "r": .red
        case "o": .orange
        case "y": .yellow
        case "g": .green
        case "b": .blue
        case "v": .violet
        default: nil
        }
    }

    enum Waypoint: Int, CaseIterable, Equatable {
        case red, orange, yellow, green, blue, violet

        func distance(to waypoint: Waypoint) -> Int {
            let count = Self.allCases.count
            let steps = (waypoint.position - position + count) % count
            return steps == 0 ? count : steps
        }

        func steps(to other: Waypoint) -> Int {
            let count = Self.allCases.count

            return (position - other.position + count) % count
        }

        private var position: Int {
            Self.allCases.firstIndex(of: self) ?? 0
        }
    }

    struct Solution: Executable {
        let input: [Waypoint]

        func execute() -> Result<String, AdventError> {
            var startingPosition = Waypoint.red
            let result = input.reduce(0) { partialResult, waypoint in
                var newResult = partialResult
                newResult += startingPosition.distance(to: waypoint)
                startingPosition = waypoint

                return newResult
            }

            return .success("\(result)")
        }
    }

    struct PartTwo: Executable {
        let input: [Waypoint]

        func execute() -> Result<String, AdventError> {
            .success("")
        }
    }
}
