import AdventOfCodeKit
import Testing

@testable import Solutions

struct AllDaysTests {
    /// Expected example answers per day name and part.
    private let expected: [String: [Part: String]] = [
        "Day1": [.one: "186276", .two: "193050"],
        "Day2": [.one: "16", .two: "32"],
        "Day3": [.one: "5", .two: "6"],
        "Day4": [.one: "16", .two: "16"],
        "Day5": [.one: "4268", .two: "35332647"],
    ]

    @Test(arguments: Part.allCases)
    func `given example input, every day solves the part correctly`(part: Part) throws {
        // Days may use a different example file per part, so load them per part.
        let days = try AllDays.days(source: .example(part: part))

        for day in days {
            let answers = try #require(expected[day.name], "No expected answers for \(day.name)")
            let solution = try #require(day.solutions[part])
            let answer = try #require(answers[part])

            #expect(
                solution.execute() == .success(answer),
                "\(day.name), part \(part.rawValue)"
            )
        }
    }
}
