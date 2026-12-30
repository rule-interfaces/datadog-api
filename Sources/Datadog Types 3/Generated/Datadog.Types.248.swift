public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyRemoteActionRshellScopeRule: Hashable, Sendable, JSON.Coded {
        public var access: Datadog.ExecutionPolicyRemoteActionRshellScopeRule.Access
        public var targetPaths: [String]

        public init(access: Datadog.ExecutionPolicyRemoteActionRshellScopeRule.Access, targetPaths: [String]) {
            self.access = access
            self.targetPaths = targetPaths
        }
    }
}

extension Datadog.ExecutionPolicyRemoteActionRshellScopeRule.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read_only": .readOnly
            case "read_write": .readWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readOnly: "read_only"
        case .readWrite: "read_write"
        case .other(let value): value
        }
    }
}

extension Datadog.ExecutionPolicyRemoteActionRshellScopeRule {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readOnly
        case readWrite
        case other(String)
    }
}
