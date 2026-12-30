public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGeneratedMetricIncrementByField: Hashable, Sendable, JSON.Coded {
        public var field: String
        public let strategy: Datadog.ObservabilityPipelineGeneratedMetricIncrementByField.Strategy

        public init(field: String) {
            self.field = field
            self.strategy = .incrementByField
        }

        private init(field: String, strategy: Datadog.ObservabilityPipelineGeneratedMetricIncrementByField.Strategy) {
            self.field = field
            self.strategy = strategy
        }
    }
}

extension Datadog.ObservabilityPipelineGeneratedMetricIncrementByField.Strategy {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGeneratedMetricIncrementByField {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incrementByField = "increment_by_field"
    }
}
