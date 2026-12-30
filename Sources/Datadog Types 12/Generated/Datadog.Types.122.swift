public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationRuleSummary: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricTagAggregationRuleSummaryAttributes
        public var id: String
        public let type: Datadog.MetricTagAggregationRuleSummary.TypeValue

        public init(attributes: Datadog.MetricTagAggregationRuleSummaryAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricTagAggregationRules
        }

        private init(attributes: Datadog.MetricTagAggregationRuleSummaryAttributes, id: String, type: Datadog.MetricTagAggregationRuleSummary.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricTagAggregationRuleSummary.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagAggregationRuleSummary {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricTagAggregationRules = "metric_tag_aggregation_rules"
    }
}
