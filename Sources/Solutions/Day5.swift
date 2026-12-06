import AdventOfCodeKit
import Foundation

public struct Day5: Day {
    public var solutions: [Part: any Executable]

    public init(source: Source = .puzzle) throws(AdventError) {
        let microwave = try Self.parse(Self.input(for: source))

        self.solutions = [
            .one: Solution(behaviour: .threePresses, microwave: microwave),
            .two: Solution(behaviour: .unlimitedPressesOnFourDigitScreen, microwave: microwave),
        ]
    }

    private static func parse(_ contents: String) throws(AdventError) -> Microwave {
        var buttons: [MicrowaveButton] = []

        for label in contents.split(whereSeparator: \.isWhitespace) {
            buttons.append(try button(from: String(label.dropFirst().dropLast())))
        }

        return Microwave(buttons: buttons)
    }

    private static func button(from instruction: String) throws(AdventError) -> MicrowaveButton {
        let button: MicrowaveButton? = if instruction == "oct" {
            .octal
        } else if instruction == "bksp" {
            .backspace
        } else if instruction.hasPrefix("*"), let factor = Int(instruction.dropFirst()) {
            .multiply(by: factor)
        } else if instruction.hasPrefix("/"), let divisor = Int(instruction.dropFirst()) {
            .divide(by: divisor)
        } else if let (old, new) = Self.digits(in: instruction, separatedBy: "->") {
            .replace(old, by: new)
        } else if let digits = Int(instruction) {
            .append(digits)
        } else {
            nil
        }

        guard let button else { throw .invalidInput(instruction) }
        return button
    }

    private static func digits(in text: String, separatedBy separator: String) -> (Int, Int)? {
        let parts = text.components(separatedBy: separator)
        guard parts.count == 2, let first = Int(parts[0]), let second = Int(parts[1]) else { return nil }

        return (first, second)
    }

    struct Microwave {
        let buttons: [MicrowaveButton]
        var screenLimit: Int?
        var display = 0

        /// The microwave after pressing `button`. A button that can't be applied does nothing.
        func pressing(_ button: MicrowaveButton) -> Microwave {
            guard let newDisplay = display(after: button), fitsOnScreen(newDisplay) else { return self }

            var microwave = self
            microwave.display = newDisplay
            return microwave
        }

        /// Every number the display can show after at most `maxPresses` presses (any number if nil).
        func reachableNumbers(maxPresses: Int? = nil) -> Set<Int> {
            var reached: Set = [display]
            var newlyReached = [self]
            var presses = 0

            while !newlyReached.isEmpty, presses < maxPresses ?? .max {
                newlyReached = newlyReached
                    .flatMap { microwave in buttons.map(microwave.pressing) }
                    .filter { reached.insert($0.display).inserted }
                presses += 1
            }

            return reached
        }

        private func fitsOnScreen(_ number: Int) -> Bool {
            number <= screenLimit ?? .max
        }

        private func display(after button: MicrowaveButton) -> Int? {
            switch button {
            case .append(let digits):
                return display == 0 ? digits : Int("\(display)\(digits)")
            case .multiply(let factor):
                let (product, overflowed) = display.multipliedReportingOverflow(by: factor)
                return overflowed ? nil : product
            case .divide(let divisor):
                return divisor == 0 ? nil : display / divisor
            case .replace(let old, let new):
                return Int("\(display)".replacing("\(old)", with: "\(new)"))
            case .octal:
                return Int(String(display, radix: 8))
            case .backspace:
                return display / 10
            }
        }
    }

    enum MicrowaveButton {
        case append(Int) // [A]
        case multiply(by: Int) // [*A]
        case divide(by: Int) // [/A]
        case replace(Int, by: Int) // [A->B]
        case octal // [oct]
        case backspace // [bksp]
    }

    enum Behaviour { case threePresses, unlimitedPressesOnFourDigitScreen }

    struct Solution: Executable {
        let behaviour: Behaviour
        let microwave: Microwave

        func execute() -> Result<String, AdventError> {
            var microwave = microwave
            let maxPresses: Int?

            switch behaviour {
            case .threePresses:
                maxPresses = 3
            case .unlimitedPressesOnFourDigitScreen:
                maxPresses = nil
                microwave.screenLimit = 9999
            }

            let sum = microwave.reachableNumbers(maxPresses: maxPresses).reduce(0, +)

            return .success("\(sum)")
        }
    }
}
