public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStatusPageEmailAccessPolicyRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var effect: Datadog.CreateStatusPageEmailAccessPolicyRequestDataAttributes.Effect
        public var pattern: String

        public init(effect: Datadog.CreateStatusPageEmailAccessPolicyRequestDataAttributes.Effect, pattern: String) {
            self.effect = effect
            self.pattern = pattern
        }
    }
}

extension Datadog.CreateStatusPageEmailAccessPolicyRequestDataAttributes.Effect {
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

extension Datadog.CreateStatusPageEmailAccessPolicyRequestDataAttributes {
    public enum Effect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
