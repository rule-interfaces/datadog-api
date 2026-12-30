public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleMutationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricTagAggregationRuleSummary
        public var meta: Datadog.MetricTagAggregationRuleMutationMeta

        public init(data: Datadog.MetricTagAggregationRuleSummary, meta: Datadog.MetricTagAggregationRuleMutationMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
