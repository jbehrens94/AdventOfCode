import AdventOfCodeKit
import Foundation

public struct Day3: Day {
    public var solutions: [Part: any Executable]

    public init(source: Source = .puzzle) throws(AdventError) {
        let input = try Self.parse(Self.input(for: source))

        self.solutions = [
            .one: Solution(behaviour: .strict, input: input),
            .two: Solution(behaviour: .rotated, input: input)
        ]
    }

    private static func parse(_ contents: String) throws(AdventError) -> Matrix<ForestTile> {
        let rows = contents.split(separator: "\n")
        let columns = rows.first?.count ?? 0
        let tiles = contents
            .map(String.init)
            .compactMap(ForestTile.init)

        return Matrix(
            rows: rows.count,
            columns: columns,
            grid: tiles
        )
    }

    enum Behaviour {
        case strict, rotated
    }

    enum ForestTile: String, CaseIterable, Equatable {
        case floor = ".", tree = "#"
    }

    struct Solution: Executable {
        let behaviour: Behaviour
        let input: Matrix<ForestTile>

        func execute() -> Result<String, AdventError> {
            var count = 0

            for (row, column) in input.indices2D where input[row, column] == .tree {
                for dRow in 1..<max(input.rows, 1) {
                    let dColumns = behaviour == .rotated ? 0..<input.columns : 0..<1

                    for dColumn in dColumns where isSquare(row, column, dRow, dColumn) {
                        count += 1
                    }
                }
            }

            return .success("\(count)")
        }

        private func isSquare(_ row: Int, _ column: Int, _ dRow: Int, _ dColumn: Int) -> Bool {
            input[safe: row + dRow, column + dColumn] == .tree
                && input[safe: row + dRow - dColumn, column + dColumn + dRow] == .tree
                && input[safe: row - dColumn, column + dRow] == .tree
        }
    }
}
