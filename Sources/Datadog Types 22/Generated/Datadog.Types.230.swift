public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdByHandle: String?
        public var excludeTagsMode: Bool?
        public var ignoredMetricNameMatches: [String]?
        public var metricNameMatches: [String]?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedByHandle: String?
        public var name: String?
        public var options: Datadog.TagIndexingRuleOptions?
        public var ruleOrder: Int64?
        public var tags: [String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdByHandle: String? = nil,
            excludeTagsMode: Bool? = nil,
            ignoredMetricNameMatches: [String]? = nil,
            metricNameMatches: [String]? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedByHandle: String? = nil,
            name: String? = nil,
            options: Datadog.TagIndexingRuleOptions? = nil,
            ruleOrder: Int64? = nil,
            tags: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.createdByHandle = createdByHandle
            self.excludeTagsMode = excludeTagsMode
            self.ignoredMetricNameMatches = ignoredMetricNameMatches
            self.metricNameMatches = metricNameMatches
            self.modifiedAt = modifiedAt
            self.modifiedByHandle = modifiedByHandle
            self.name = name
            self.options = options
            self.ruleOrder = ruleOrder
            self.tags = tags
        }
    }
}
