public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var excludeTagsMode: Bool?
        public var ignoredMetricNameMatches: [String]?
        public var metricNameMatches: [String]?
        public var name: String?
        public var options: Datadog.TagIndexingRuleOptions?
        public var ruleOrder: Int64?
        public var tags: [String]?

        public init(
            excludeTagsMode: Bool? = nil,
            ignoredMetricNameMatches: [String]? = nil,
            metricNameMatches: [String]? = nil,
            name: String? = nil,
            options: Datadog.TagIndexingRuleOptions? = nil,
            ruleOrder: Int64? = nil,
            tags: [String]? = nil
        ) {
            self.excludeTagsMode = excludeTagsMode
            self.ignoredMetricNameMatches = ignoredMetricNameMatches
            self.metricNameMatches = metricNameMatches
            self.name = name
            self.options = options
            self.ruleOrder = ruleOrder
            self.tags = tags
        }
    }
}
