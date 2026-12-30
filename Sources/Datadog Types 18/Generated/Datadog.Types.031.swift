public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationEstimateListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricTagAggregationEstimate]

        public init(data: [Datadog.MetricTagAggregationEstimate]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricTagAggregationRuleSummary]

        public init(data: [Datadog.MetricTagAggregationRuleSummary]) {
            self.data = data
        }
    }
}
