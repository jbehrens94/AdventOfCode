import Foundation

/// Which input a day should be loaded with.
public enum Source: Sendable {
    case puzzle
    case example(part: Part)
}
