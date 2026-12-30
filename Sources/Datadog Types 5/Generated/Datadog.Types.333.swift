public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGeneratedMetricIncrementByOne: Hashable, Sendable, JSON.Coded {
        public let strategy: Datadog.ObservabilityPipelineGeneratedMetricIncrementByOne.Strategy

        public init() {
            self.strategy = .incrementByOne
        }

        private init(strategy: Datadog.ObservabilityPipelineGeneratedMetricIncrementByOne.Strategy) {
            self.strategy = strategy
        }
    }
}

extension Datadog.ObservabilityPipelineGeneratedMetricIncrementByOne.Strategy {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGeneratedMetricIncrementByOne {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incrementByOne = "increment_by_one"
    }
}
