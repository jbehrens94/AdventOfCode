import Foundation

public struct Matrix<T> {
    public let rows: Int
    public let columns: Int
    public private(set) var grid: [T]

    public init(rows: Int, columns: Int, grid: [T]) {
        precondition(grid.count == rows * columns, "Grid size doesn't match dimensions")
        self.rows = rows
        self.columns = columns
        self.grid = grid
    }

    public init(rows: Int, columns: Int, repeating value: T) {
        self.init(rows: rows, columns: columns, grid: Array(repeating: value, count: rows * columns))
    }

    public func isIndexValid(at row: Int, and column: Int) -> Bool {
        row >= 0 && row < rows && column >= 0 && column < columns
    }

    public subscript(row: Int, column: Int) -> T {
        get {
            precondition(isIndexValid(at: row, and: column), "Index out of range")
            return grid[(row * columns) + column]
        }
        set {
            precondition(isIndexValid(at: row, and: column), "Index out of range")
            grid[(row * columns) + column] = newValue
        }
    }

    /// Safe access, returns nil when out of bounds.
    public subscript(safe row: Int, column: Int) -> T? {
        isIndexValid(at: row, and: column) ? self[row, column] : nil
    }

    /// A single row, e.g. `matrix[row: 2]`.
    public subscript(row row: Int) -> [T] {
        precondition(row >= 0 && row < rows, "Row out of range")
        return Array(grid[(row * columns)..<((row + 1) * columns)])
    }

    /// A single column, e.g. `matrix[column: 2]`.
    public subscript(column column: Int) -> [T] {
        precondition(column >= 0 && column < columns, "Column out of range")
        return (0..<rows).map { self[$0, column] }
    }

    /// A sub-matrix, e.g. `matrix[rows: 0..<2, columns: 3..<5]`.
    public subscript(rows rowRange: Range<Int>, columns columnRange: Range<Int>) -> Matrix<T> {
        precondition(
            rowRange.lowerBound >= 0 && rowRange.upperBound <= rows
                && columnRange.lowerBound >= 0 && columnRange.upperBound <= columns,
            "Range out of bounds"
        )
        let grid = rowRange.flatMap { row in columnRange.map { self[row, $0] } }
        return Matrix(rows: rowRange.count, columns: columnRange.count, grid: grid)
    }

    public var rowValues: [[T]] { (0..<rows).map { self[row: $0] } }
    public var columnValues: [[T]] { (0..<columns).map { self[column: $0] } }

    /// All (row, column) coordinates in row-major order.
    public var indices2D: [(row: Int, column: Int)] {
        (0..<rows).flatMap { row in (0..<columns).map { (row: row, column: $0) } }
    }

    /// Every `height` x `width` sub-matrix, in row-major order. Useful for pattern matching.
    public func windows(height: Int, width: Int) -> [Matrix<T>] {
        guard height > 0, width > 0, height <= rows, width <= columns else { return [] }
        return (0...(rows - height)).flatMap { row in
            (0...(columns - width)).map { column in
                self[rows: row..<(row + height), columns: column..<(column + width)]
            }
        }
    }
}

// Flat, array-like behaviour (map, filter, count, first(where:), enumerated, ...).
extension Matrix: RandomAccessCollection, MutableCollection {
    public var startIndex: Int { grid.startIndex }
    public var endIndex: Int { grid.endIndex }

    public subscript(position: Int) -> T {
        get { grid[position] }
        set { grid[position] = newValue }
    }
}

extension Matrix: Equatable where T: Equatable {}
extension Matrix: Hashable where T: Hashable {}
