import AdventOfCodeKit
import Foundation

public struct Day2: Day {
    public var solutions: [Part: any Executable]

    public init(source: Source = .puzzle) throws(AdventError) {
        let input = try Self.parse(Self.input(for: source))

        self.solutions = [
            .one: Solution(behaviour: .simple, input: input),
            .two: Solution(behaviour: .rearranged, input: input)
        ]
    }

    private static func parse(_ contents: String) throws(AdventError) -> [Waypoint] {
        contents.map { $0 }.compactMap(Waypoint.init(character:))
    }

    enum Waypoint: Int, CaseIterable, Equatable {
        case red, orange, yellow, green, blue, violet

        init?(character: Character) {
            switch character {
            case "r": self = .red
            case "o": self = .orange
            case "y": self = .yellow
            case "g": self = .green
            case "b": self = .blue
            case "v": self = .violet
            default: return nil
            }
        }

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
        enum Behaviour {
            case simple, rearranged
        }

        let behaviour: Behaviour
        let input: [Waypoint]

        func execute() -> Result<String, AdventError> {
            var startingPosition = Waypoint.red
            let input: [Waypoint] = switch behaviour {
            case .simple: input
            case .rearranged: rearrange(input: input, from: startingPosition)
            }
            let result = input.reduce(0) { partialResult, waypoint in
                var newResult = partialResult
                newResult += startingPosition.distance(to: waypoint)
                startingPosition = waypoint

                return newResult
            }

            return .success("\(result)")
        }

        private func rearrange(input: [Waypoint], from start: Waypoint = .red) -> [Waypoint] {
            input.sorted { start.steps(to: $0) < start.steps(to: $1) }
        }
    }
}
