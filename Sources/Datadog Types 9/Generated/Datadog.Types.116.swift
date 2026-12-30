import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityPolicyCreateAttributes: Hashable, Sendable, JSON.Coded {
        @Named("basedOn")
        public var basedOn: String
        public var description: String
        public var name: String
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("protectionPresets")
        public var protectionPresets: [Datadog.ApplicationSecurityPolicyCreateAttributes.ProtectionPresets]?
        public var rules: [Datadog.ApplicationSecurityPolicyRuleOverride]?
        public var rulesets: [Datadog.ApplicationSecurityPolicyRulesetOverride]?
        public var scope: [Datadog.ApplicationSecurityPolicyScope]?
        public var version: Int64?

        public init(
            basedOn: String,
            description: String,
            name: String,
            isDefault: Bool? = nil,
            protectionPresets: [Datadog.ApplicationSecurityPolicyCreateAttributes.ProtectionPresets]? = nil,
            rules: [Datadog.ApplicationSecurityPolicyRuleOverride]? = nil,
            rulesets: [Datadog.ApplicationSecurityPolicyRulesetOverride]? = nil,
            scope: [Datadog.ApplicationSecurityPolicyScope]? = nil,
            version: Int64? = nil
        ) {
            self.basedOn = basedOn
            self.description = description
            self.name = name
            self.isDefault = isDefault
            self.protectionPresets = protectionPresets
            self.rules = rules
            self.rulesets = rulesets
            self.scope = scope
            self.version = version
        }
    }
}

extension Datadog.ApplicationSecurityPolicyCreateAttributes.ProtectionPresets {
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

extension Datadog.ApplicationSecurityPolicyCreateAttributes {
    public enum ProtectionPresets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attackTools
        case rasp
        case allConfidenceOne
        case other(String)
    }
}
