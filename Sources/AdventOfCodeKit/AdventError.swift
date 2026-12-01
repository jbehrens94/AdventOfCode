import Foundation

public enum AdventError: LocalizedError, Equatable {
    case missingResource(String)
    case unreadableResource(String)
    case invalidInput(String)

    public var errorDescription: String? {
        switch self {
        case .missingResource(let name): "Missing resource \(name)"
        case .unreadableResource(let name): "Unable to read resource \(name)"
        case .invalidInput(let line): "Invalid input line: \(line)"
        }
    }
}
