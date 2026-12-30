public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricMetadataListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricMetadataData]

        public init(data: [Datadog.MetricMetadataData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricSuggestedTagsAndAggregationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricSuggestedTagsAndAggregations?

        public init(data: Datadog.MetricSuggestedTagsAndAggregations? = nil) {
            self.data = data
        }
    }
}
