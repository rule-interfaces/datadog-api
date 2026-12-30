public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatadogMetricsDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineDatadogMetricsDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?

        public init(id: String, inputs: [String], buffer: Datadog.ObservabilityPipelineBufferOptions? = nil) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.type = .datadogMetrics
        }

        private init(id: String, inputs: [String], type: Datadog.ObservabilityPipelineDatadogMetricsDestination.TypeValue, buffer: Datadog.ObservabilityPipelineBufferOptions?) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
        }
    }
}

extension Datadog.ObservabilityPipelineDatadogMetricsDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDatadogMetricsDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogMetrics = "datadog_metrics"
    }
}
