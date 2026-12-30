import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("isDefault")
        public var isDefault: Bool
        public var name: String
        @Named("protectionPresets")
        public var protectionPresets: [Datadog.ApplicationSecurityPolicyUpdateAttributes.ProtectionPresets]
        public var rules: [Datadog.ApplicationSecurityPolicyRuleOverride]
        public var scope: [Datadog.ApplicationSecurityPolicyScope]
        public var version: Int64
        public var rulesets: [Datadog.ApplicationSecurityPolicyRulesetOverride]?

        public init(
            description: String,
            isDefault: Bool,
            name: String,
            protectionPresets: [Datadog.ApplicationSecurityPolicyUpdateAttributes.ProtectionPresets],
            rules: [Datadog.ApplicationSecurityPolicyRuleOverride],
            scope: [Datadog.ApplicationSecurityPolicyScope],
            version: Int64,
            rulesets: [Datadog.ApplicationSecurityPolicyRulesetOverride]? = nil
        ) {
            self.description = description
            self.isDefault = isDefault
            self.name = name
            self.protectionPresets = protectionPresets
            self.rules = rules
            self.scope = scope
            self.version = version
            self.rulesets = rulesets
        }
    }
}

extension Datadog.ApplicationSecurityPolicyUpdateAttributes.ProtectionPresets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attack-tools": .attackTools
            case "rasp": .rasp
            case "all-confidence-one": .allConfidenceOne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attackTools: "attack-tools"
        case .rasp: "rasp"
        case .allConfidenceOne: "all-confidence-one"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityPolicyUpdateAttributes {
    public enum ProtectionPresets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attackTools
        case rasp
        case allConfidenceOne
        case other(String)
    }
}
