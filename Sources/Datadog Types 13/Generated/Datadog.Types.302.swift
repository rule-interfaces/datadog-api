public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricTagsProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var rules: [Datadog.ObservabilityPipelineMetricTagsProcessorRule]
        public let type: Datadog.ObservabilityPipelineMetricTagsProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, rules: [Datadog.ObservabilityPipelineMetricTagsProcessorRule], displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.rules = rules
            self.displayName = displayName
            self.type = .metricTags
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            rules: [Datadog.ObservabilityPipelineMetricTagsProcessorRule],
            type: Datadog.ObservabilityPipelineMetricTagsProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.rules = rules
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineMetricTagsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMetricTagsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricTags = "metric_tags"
    }
}
