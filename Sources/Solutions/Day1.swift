import AdventOfCodeKit
import Foundation

public struct Day1: Day {
    public var solutions: [Part: any Executable]

    public init(source: Source = .puzzle) throws(AdventError) {
        let input = try Self.parse(Self.input(for: source))

        self.solutions = [
            .one: Solution(input: input, order: .mostFrequent),
            .two: Solution(input: input, order: .leastFrequent)
        ]
    }

    static func parse(_ contents: String) throws(AdventError) -> [Int] {
        try contents.split(separator: "\n").map { line throws(AdventError) in
            guard let number = Int(line) else {
                throw .invalidInput(String(line))
            }
            return number
        }
    }

    struct Solution: Executable {
        enum Order {
            case mostFrequent
            case leastFrequent
        }

        let input: [Int]
        let order: Order

        func execute() -> Result<String, AdventError> {
            // The key is the actual number, the value is the amount of occurrences in the input.
            let occurrences = Dictionary(input.map { ($0, 1) }, uniquingKeysWith: +)
            let result: Int = occurrences
                .sorted(by: areInOrder)
                .prefix(3)
                .map(\.key)
                .reduce(1, *)

            return .success("\(result)")
        }

        // Ties are broken by the number itself to keep the result deterministic.
        private func areInOrder(
            _ lhs: (key: Int, value: Int),
            _ rhs: (key: Int, value: Int)
        ) -> Bool {
            switch order {
            case .mostFrequent: (lhs.value, lhs.key) > (rhs.value, rhs.key)
            case .leastFrequent: (lhs.value, lhs.key) < (rhs.value, rhs.key)
            }
        }
    }
}
