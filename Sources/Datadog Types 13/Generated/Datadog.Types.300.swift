public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAddMetricTagsProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var tags: [Datadog.ObservabilityPipelineFieldValue]
        public let type: Datadog.ObservabilityPipelineAddMetricTagsProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, tags: [Datadog.ObservabilityPipelineFieldValue], displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.tags = tags
            self.displayName = displayName
            self.type = .addMetricTags
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            tags: [Datadog.ObservabilityPipelineFieldValue],
            type: Datadog.ObservabilityPipelineAddMetricTagsProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.tags = tags
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineAddMetricTagsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAddMetricTagsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addMetricTags = "add_metric_tags"
    }
}
