public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleMetricAttributes: Hashable, Sendable, JSON.Coded {
        public var excludeTagsMode: Bool
        public var tags: [String]
        public var updatedTimestamp: Int64

        public init(excludeTagsMode: Bool, tags: [String], updatedTimestamp: Int64) {
            self.excludeTagsMode = excludeTagsMode
            self.tags = tags
            self.updatedTimestamp = updatedTimestamp
        }
    }
}
