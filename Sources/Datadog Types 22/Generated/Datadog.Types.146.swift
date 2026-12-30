public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var metricNameMatches: [String]
        public var name: String
        public var excludeTagsMode: Bool?
        public var ignoredMetricNameMatches: [String]?
        public var options: Datadog.TagIndexingRuleOptions?
        public var tags: [String]?

        public init(
            metricNameMatches: [String],
            name: String,
            excludeTagsMode: Bool? = nil,
            ignoredMetricNameMatches: [String]? = nil,
            options: Datadog.TagIndexingRuleOptions? = nil,
            tags: [String]? = nil
        ) {
            self.metricNameMatches = metricNameMatches
            self.name = name
            self.excludeTagsMode = excludeTagsMode
            self.ignoredMetricNameMatches = ignoredMetricNameMatches
            self.options = options
            self.tags = tags
        }
    }
}
