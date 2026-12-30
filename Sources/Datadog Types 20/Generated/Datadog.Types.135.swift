public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyWriteAttributes: Hashable, Sendable, JSON.Coded {
        public var actionPattern: Datadog.ExecutionPolicyActionPattern
        public var effect: Datadog.ExecutionPolicyWriteAttributes.Effect
        public var name: String
        public var scope: Datadog.ExecutionPolicyScope?
        public var targets: [Datadog.ExecutionPolicyTarget]?

        public init(
            actionPattern: Datadog.ExecutionPolicyActionPattern,
            effect: Datadog.ExecutionPolicyWriteAttributes.Effect,
            name: String,
            scope: Datadog.ExecutionPolicyScope? = nil,
            targets: [Datadog.ExecutionPolicyTarget]? = nil
        ) {
            self.actionPattern = actionPattern
            self.effect = effect
            self.name = name
            self.scope = scope
            self.targets = targets
        }
    }
}

extension Datadog.ExecutionPolicyWriteAttributes.Effect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Datadog.ExecutionPolicyWriteAttributes {
    public enum Effect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
