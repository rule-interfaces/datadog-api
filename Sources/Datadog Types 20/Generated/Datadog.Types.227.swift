public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyAttributes: Hashable, Sendable, JSON.Coded {
        public var actionPattern: Datadog.ExecutionPolicyActionPattern
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var effect: Datadog.ExecutionPolicyAttributes.Effect
        public var name: String
        public var targets: [Datadog.ExecutionPolicyTarget]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedBy: String
        public var version: Int32
        public var scope: Datadog.ExecutionPolicyScope?

        public init(
            actionPattern: Datadog.ExecutionPolicyActionPattern,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            effect: Datadog.ExecutionPolicyAttributes.Effect,
            name: String,
            targets: [Datadog.ExecutionPolicyTarget],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedBy: String,
            version: Int32,
            scope: Datadog.ExecutionPolicyScope? = nil
        ) {
            self.actionPattern = actionPattern
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.effect = effect
            self.name = name
            self.targets = targets
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.version = version
            self.scope = scope
        }
    }
}

extension Datadog.ExecutionPolicyAttributes.Effect {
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

extension Datadog.ExecutionPolicyAttributes {
    public enum Effect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
