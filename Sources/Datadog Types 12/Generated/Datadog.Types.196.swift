public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricSuggestedTagsAttributes: Hashable, Sendable, JSON.Coded {
        public var activeAggregations: [Datadog.MetricCustomAggregation]?
        public var activeTags: [String]?

        public init(activeAggregations: [Datadog.MetricCustomAggregation]? = nil, activeTags: [String]? = nil) {
            self.activeAggregations = activeAggregations
            self.activeTags = activeTags
        }
    }
}
