public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagConfigurationUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregations: [Datadog.MetricCustomAggregation]?
        public var excludeTagsMode: Bool?
        public var includePercentiles: Bool?
        public var tags: [String]?

        public init(aggregations: [Datadog.MetricCustomAggregation]? = nil, excludeTagsMode: Bool? = nil, includePercentiles: Bool? = nil, tags: [String]? = nil) {
            self.aggregations = aggregations
            self.excludeTagsMode = excludeTagsMode
            self.includePercentiles = includePercentiles
            self.tags = tags
        }
    }
}
