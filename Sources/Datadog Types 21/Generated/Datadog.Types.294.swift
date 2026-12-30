public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGenerateMetricsProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public let type: Datadog.ObservabilityPipelineGenerateMetricsProcessor.TypeValue
        public var displayName: String?
        public var include: String?
        public var metrics: [Datadog.ObservabilityPipelineGeneratedMetric]?

        public init(enabled: Bool, id: String, displayName: String? = nil, include: String? = nil, metrics: [Datadog.ObservabilityPipelineGeneratedMetric]? = nil) {
            self.enabled = enabled
            self.id = id
            self.displayName = displayName
            self.include = include
            self.metrics = metrics
            self.type = .generateDatadogMetrics
        }

        private init(
            enabled: Bool,
            id: String,
            type: Datadog.ObservabilityPipelineGenerateMetricsProcessor.TypeValue,
            displayName: String?,
            include: String?,
            metrics: [Datadog.ObservabilityPipelineGeneratedMetric]?
        ) {
            self.enabled = enabled
            self.id = id
            self.type = type
            self.displayName = displayName
            self.include = include
            self.metrics = metrics
        }
    }
}

extension Datadog.ObservabilityPipelineGenerateMetricsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGenerateMetricsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case generateDatadogMetrics = "generate_datadog_metrics"
    }
}
