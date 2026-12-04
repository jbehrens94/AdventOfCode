import AdventOfCodeKit
import Foundation

public struct Day4: Day {
    public var solutions: [Part: any Executable]

    public init(source: Source = .puzzle) throws(AdventError) {
        let input = try Self.parse(Self.input(for: source))

        self.solutions = [
            .one: Solution(behaviour: .normal, input: input),
            .two: Solution(behaviour: .folding, input: input),
        ]
    }

    private static func parse(_ contents: String) throws(AdventError) -> [Barcode] {
        return contents
            .split(separator: "\n")
            .map(String.init)
            .map { $0.map { Color(character: $0) } }
            .map { Barcode(colors: $0) }
    }

    struct Barcode: Equatable {
        let colors: [Color]

        /// Shortest repeating pattern that matches every known color.
        var minimumInstructions: Int {
            (1...max(colors.count, 1)).first(where: fits) ?? colors.count
        }

        private func fits(length: Int) -> Bool {
            var slots = [Color?](repeating: nil, count: length)

            for (index, color) in colors.enumerated() where color != .unknown {
                let slot = index % length
                if let existing = slots[slot], existing != color { return false }
                slots[slot] = color
            }

            return true
        }
    }

    enum Color: Int, CaseIterable, Equatable {
        case red, orange, yellow, green, blue, violet, unknown

        init(character: Character) {
            switch character {
            case "r": self = .red
            case "o": self = .orange
            case "y": self = .yellow
            case "g": self = .green
            case "b": self = .blue
            case "v": self = .violet
            default: self = .unknown
            }
        }
    }

    enum Behaviour { case normal, folding }

    struct Solution: Executable {
        let behaviour: Behaviour
        let input: [Barcode]

        func execute() -> Result<String, AdventError> {
            let barcodes = switch behaviour {
            case .normal: input
            case .folding: [Barcode(colors: input.flatMap(\.colors))]
            }

            return .success("\(barcodes.map(\.minimumInstructions).reduce(0, +))")
        }
    }
}
