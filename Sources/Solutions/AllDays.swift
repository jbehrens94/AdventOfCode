import AdventOfCodeKit

/// Registry of all solved days, in order. Add new days here.
public enum AllDays {
    public static func days(source: Source = .puzzle) throws(AdventError) -> [any Day] {
        [
            try Day1(source: source),
            try Day2(source: source),
            try Day3(source: source),
            try Day4(source: source),
            try Day5(source: source),
        ]
    }

    public static var days: [any Day] {
        get throws(AdventError) { try days() }
    }
}
