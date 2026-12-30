public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var enabled: Bool
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedBy: String
        public var name: String
        public var negated: Bool
        public var required: Bool
        public var ruleType: Datadog.TagRuleAttributes.RuleType
        public var scope: String
        public var source: Datadog.TagRuleAttributes.Source
        public var tagKey: String
        public var tagValuePatterns: [String]
        public var version: Int64
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedBy: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            enabled: Bool,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedBy: String,
            name: String,
            negated: Bool,
            required: Bool,
            ruleType: Datadog.TagRuleAttributes.RuleType,
            scope: String,
            source: Datadog.TagRuleAttributes.Source,
            tagKey: String,
            tagValuePatterns: [String],
            version: Int64,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.enabled = enabled
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.negated = negated
            self.required = required
            self.ruleType = ruleType
            self.scope = scope
            self.source = source
            self.tagKey = tagKey
            self.tagValuePatterns = tagValuePatterns
            self.version = version
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
        }
    }
}

extension Datadog.TagRuleAttributes.RuleType {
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

extension Datadog.TagRuleAttributes.Source {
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

extension Datadog.TagRuleAttributes {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocking
        case surfacing
        case other(String)
    }
}

extension Datadog.TagRuleAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case spans
        case metrics
        case rum
        case feed
        case other(String)
    }
}
