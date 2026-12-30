public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let ruleType: Datadog.TagRuleCreateAttributes.RuleType
        public var scope: String
        public var source: Datadog.TagRuleCreateAttributes.Source
        public var tagKey: String
        public var tagValuePatterns: [String]
        public var enabled: Bool?
        public var negated: Bool?
        public var required: Bool?

        public init(
            name: String,
            scope: String,
            source: Datadog.TagRuleCreateAttributes.Source,
            tagKey: String,
            tagValuePatterns: [String],
            enabled: Bool? = nil,
            negated: Bool? = nil,
            required: Bool? = nil
        ) {
            self.name = name
            self.scope = scope
            self.source = source
            self.tagKey = tagKey
            self.tagValuePatterns = tagValuePatterns
            self.enabled = enabled
            self.negated = negated
            self.required = required
            self.ruleType = .surfacing
        }

        private init(
            name: String,
            ruleType: Datadog.TagRuleCreateAttributes.RuleType,
            scope: String,
            source: Datadog.TagRuleCreateAttributes.Source,
            tagKey: String,
            tagValuePatterns: [String],
            enabled: Bool?,
            negated: Bool?,
            required: Bool?
        ) {
            self.name = name
            self.ruleType = ruleType
            self.scope = scope
            self.source = source
            self.tagKey = tagKey
            self.tagValuePatterns = tagValuePatterns
            self.enabled = enabled
            self.negated = negated
            self.required = required
        }
    }
}

extension Datadog.TagRuleCreateAttributes.RuleType {
    public var description: String { rawValue }
}

extension Datadog.TagRuleCreateAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "spans": .spans
            case "metrics": .metrics
            case "rum": .rum
            case "feed": .feed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .spans: "spans"
        case .metrics: "metrics"
        case .rum: "rum"
        case .feed: "feed"
        case .other(let value): value
        }
    }
}

extension Datadog.TagRuleCreateAttributes {
    public enum RuleType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case surfacing
    }
}

extension Datadog.TagRuleCreateAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case spans
        case metrics
        case rum
        case feed
        case other(String)
    }
}
