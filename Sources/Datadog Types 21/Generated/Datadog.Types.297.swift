public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGenerateMetricsV2Processor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public let type: Datadog.ObservabilityPipelineGenerateMetricsV2Processor.TypeValue
        public var displayName: String?
        public var enabledMetricAggregation: Bool?
        public var include: String?
        public var metrics: [Datadog.ObservabilityPipelineGeneratedMetric]?

        public init(
            enabled: Bool,
            id: String,
            displayName: String? = nil,
            enabledMetricAggregation: Bool? = nil,
            include: String? = nil,
            metrics: [Datadog.ObservabilityPipelineGeneratedMetric]? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.displayName = displayName
            self.enabledMetricAggregation = enabledMetricAggregation
            self.include = include
            self.metrics = metrics
            self.type = .generateMetrics
        }

        private init(
            enabled: Bool,
            id: String,
            type: Datadog.ObservabilityPipelineGenerateMetricsV2Processor.TypeValue,
            displayName: String?,
            enabledMetricAggregation: Bool?,
            include: String?,
            metrics: [Datadog.ObservabilityPipelineGeneratedMetric]?
        ) {
            self.enabled = enabled
            self.id = id
            self.type = type
            self.displayName = displayName
            self.enabledMetricAggregation = enabledMetricAggregation
            self.include = include
            self.metrics = metrics
        }
    }
}

extension Datadog.ObservabilityPipelineGenerateMetricsV2Processor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGenerateMetricsV2Processor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case generateMetrics = "generate_metrics"
    }
}
