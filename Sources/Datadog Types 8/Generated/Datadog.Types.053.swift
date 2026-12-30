import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestCiOptions: Hashable, Sendable, JSON.Coded {
        @Named("executionRule")
        public var executionRule: Datadog.SyntheticsTestCiOptions.ExecutionRule

        public init(executionRule: Datadog.SyntheticsTestCiOptions.ExecutionRule) {
            self.executionRule = executionRule
        }
    }
}

extension Datadog.SyntheticsTestCiOptions.ExecutionRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocking": .blocking
            case "non_blocking": .nonBlocking
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocking: "blocking"
        case .nonBlocking: "non_blocking"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestCiOptions {
    public enum ExecutionRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocking
        case nonBlocking
        case skipped
        case other(String)
    }
}
