public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageEmailAccessPolicyDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var effect: Datadog.StatusPageEmailAccessPolicyDataAttributes.Effect
        public var pattern: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, effect: Datadog.StatusPageEmailAccessPolicyDataAttributes.Effect, pattern: String) {
            self.createdAt = createdAt
            self.effect = effect
            self.pattern = pattern
        }
    }
}

extension Datadog.StatusPageEmailAccessPolicyDataAttributes.Effect {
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

extension Datadog.StatusPageEmailAccessPolicyDataAttributes {
    public enum Effect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
