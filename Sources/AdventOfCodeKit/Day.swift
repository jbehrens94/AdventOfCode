import Foundation

public protocol Day {
    var solutions: [Part: any Executable] { get }
}

public enum Part: Int, CaseIterable, Sendable {
    case one = 1
    case two
}

extension Day {
    /// Resource names to try in order for the given source, derived from the type name,
    /// e.g. `Day1` -> `day1`, or `day1_part2_example` then `day1_example`.
    public static func resourceNames(for source: Source) -> [String] {
        let base = name.lowercased()
        switch source {
        case .puzzle: return [base]
        case .example(let part): return ["\(base)_part\(part.rawValue)_example", "\(base)_example"]
        }
    }
}
