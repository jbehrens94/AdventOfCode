import Foundation

public protocol Executable {
    func execute() -> Result<String, AdventError>
}
