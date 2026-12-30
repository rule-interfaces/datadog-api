public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationEstimate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MetricTagAggregationEstimateAttributes
        public var id: String
        public let type: Datadog.MetricTagAggregationEstimate.TypeValue

        public init(attributes: Datadog.MetricTagAggregationEstimateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .metricTagAggregationEstimates
        }

        private init(attributes: Datadog.MetricTagAggregationEstimateAttributes, id: String, type: Datadog.MetricTagAggregationEstimate.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MetricTagAggregationEstimate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricTagAggregationEstimate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricTagAggregationEstimates = "metric_tag_aggregation_estimates"
    }
}
