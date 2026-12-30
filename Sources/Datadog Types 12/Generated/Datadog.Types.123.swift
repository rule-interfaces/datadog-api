public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleMetric: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricTagAggregationRuleMetricAttributes
        public var id: String
        public let type: Datadog.MetricTagAggregationRuleMetric.TypeValue

        public init(attributes: Datadog.MetricTagAggregationRuleMetricAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricTagAggregationRuleMetrics
        }

        private init(attributes: Datadog.MetricTagAggregationRuleMetricAttributes, id: String, type: Datadog.MetricTagAggregationRuleMetric.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricTagAggregationRuleMetric.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagAggregationRuleMetric {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricTagAggregationRuleMetrics = "metric_tag_aggregation_rule_metrics"
    }
}
