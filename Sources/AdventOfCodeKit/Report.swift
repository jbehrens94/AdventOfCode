import Foundation

/// The outcome of running one part of a day, ready to be displayed.
public struct Report: CustomStringConvertible, Sendable {
    public let day: String
    public let part: Part
    public let outcome: Result<String, AdventError>

    public var description: String {
        switch outcome {
        case .success(let answer): "\(day), part \(part.rawValue): \(answer)"
        case .failure(let error): "\(day), part \(part.rawValue): error: \(error.localizedDescription)"
        }
    }
}

extension Day {
    /// Display name derived from the type, e.g. `Day1`.
    public static var name: String { "\(self)" }
    public var name: String { type(of: self).name }

    public func reports() -> [Report] {
        Part.allCases.compactMap { part in
            solutions[part].map { Report(day: name, part: part, outcome: $0.execute()) }
        }
    }
}
