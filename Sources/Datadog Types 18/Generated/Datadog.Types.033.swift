public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricTagAggregationRuleMetric]
        public var links: Datadog.MetricTagAggregationRulePageLinks
        public var meta: Datadog.MetricTagAggregationRuleMeta

        public init(data: [Datadog.MetricTagAggregationRuleMetric], links: Datadog.MetricTagAggregationRulePageLinks, meta: Datadog.MetricTagAggregationRuleMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
