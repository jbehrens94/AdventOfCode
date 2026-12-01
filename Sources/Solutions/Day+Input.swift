import AdventOfCodeKit
import Foundation

extension Day {
    /// Reads the input file for this day from the Solutions bundle.
    static func input(for source: Source) throws(AdventError) -> String {
        let names = resourceNames(for: source)
        let found = names.lazy.compactMap { name in
            Bundle.module.url(forResource: name, withExtension: "txt").map { (name, $0) }
        }.first
        guard let (name, url) = found else {
            throw .missingResource(names.joined(separator: " or "))
        }
        guard let contents = try? String(contentsOf: url, encoding: .utf8) else {
            throw .unreadableResource(name)
        }
        return contents
    }
}
