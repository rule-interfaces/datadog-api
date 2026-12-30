public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var name: String?
        public var negated: Bool?
        public var required: Bool?
        public var ruleType: Datadog.TagRuleUpdateAttributes.RuleType?
        public var scope: String?
        public var tagKey: String?
        public var tagValuePatterns: [String]?

        public init(
            enabled: Bool? = nil,
            name: String? = nil,
            negated: Bool? = nil,
            required: Bool? = nil,
            ruleType: Datadog.TagRuleUpdateAttributes.RuleType? = nil,
            scope: String? = nil,
            tagKey: String? = nil,
            tagValuePatterns: [String]? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.negated = negated
            self.required = required
            self.ruleType = ruleType
            self.scope = scope
            self.tagKey = tagKey
            self.tagValuePatterns = tagValuePatterns
        }
    }
}

extension Datadog.TagRuleUpdateAttributes.RuleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocking": .blocking
            case "surfacing": .surfacing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocking: "blocking"
        case .surfacing: "surfacing"
        case .other(let value): value
        }
    }
}

extension Datadog.TagRuleUpdateAttributes {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocking
        case surfacing
        case other(String)
    }
}
