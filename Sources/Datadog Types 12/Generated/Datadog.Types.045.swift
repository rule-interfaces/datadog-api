public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricTagAggregationRuleUpdateAttributes
        public var id: String
        public let type: Datadog.MetricTagAggregationRuleUpdateData.TypeValue

        public init(attributes: Datadog.MetricTagAggregationRuleUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricTagAggregationRules
        }

        private init(attributes: Datadog.MetricTagAggregationRuleUpdateAttributes, id: String, type: Datadog.MetricTagAggregationRuleUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricTagAggregationRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagAggregationRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricTagAggregationRules = "metric_tag_aggregation_rules"
    }
}
