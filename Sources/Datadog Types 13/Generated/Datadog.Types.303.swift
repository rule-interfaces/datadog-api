public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineRenameMetricTagsProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var tags: [Datadog.ObservabilityPipelineRenameMetricTagsProcessorTag]
        public let type: Datadog.ObservabilityPipelineRenameMetricTagsProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, tags: [Datadog.ObservabilityPipelineRenameMetricTagsProcessorTag], displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.tags = tags
            self.displayName = displayName
            self.type = .renameMetricTags
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            tags: [Datadog.ObservabilityPipelineRenameMetricTagsProcessorTag],
            type: Datadog.ObservabilityPipelineRenameMetricTagsProcessor.TypeValue,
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

extension Datadog.ObservabilityPipelineRenameMetricTagsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineRenameMetricTagsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case renameMetricTags = "rename_metric_tags"
    }
}
