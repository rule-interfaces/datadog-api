public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPatchTestOperation: Hashable, Sendable, JSON.Coded {
        public var op: Datadog.SyntheticsPatchTestOperation.Op?
        public var path: String?
        public var value: JSON?

        public init(op: Datadog.SyntheticsPatchTestOperation.Op? = nil, path: String? = nil, value: JSON? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Datadog.SyntheticsPatchTestOperation.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "replace": .replace
            case "move": .move
            case "copy": .copy
            case "test": .test
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .replace: "replace"
        case .move: "move"
        case .copy: "copy"
        case .test: "test"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsPatchTestOperation {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case move
        case copy
        case test
        case other(String)
    }
}
