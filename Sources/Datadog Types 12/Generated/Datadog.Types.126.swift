import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricEstimate: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricEstimate.TypeValue.metricCardinalityEstimate)
        public let type: Datadog.MetricEstimate.TypeValue
        public var attributes: Datadog.MetricEstimateAttributes?
        public var id: String?

        public init(attributes: Datadog.MetricEstimateAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .metricCardinalityEstimate
        }

        private init(type: Datadog.MetricEstimate.TypeValue, attributes: Datadog.MetricEstimateAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MetricEstimate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricEstimate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricCardinalityEstimate = "metric_cardinality_estimate"
    }
}
