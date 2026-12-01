import AdventOfCodeKit
import Solutions

@main
struct AdventOfCode {
    static func main() {
        do {
            try AllDays.days()
                .flatMap { $0.reports() }
                .forEach { print($0) }
        } catch {
            print("error: \(error.localizedDescription)")
        }
    }
}
