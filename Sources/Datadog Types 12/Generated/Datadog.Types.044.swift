public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricTagAggregationRuleCreateAttributes
        public let type: Datadog.MetricTagAggregationRuleCreateData.TypeValue

        public init(attributes: Datadog.MetricTagAggregationRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .metricTagAggregationRules
        }

        private init(attributes: Datadog.MetricTagAggregationRuleCreateAttributes, type: Datadog.MetricTagAggregationRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MetricTagAggregationRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagAggregationRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricTagAggregationRules = "metric_tag_aggregation_rules"
    }
}
