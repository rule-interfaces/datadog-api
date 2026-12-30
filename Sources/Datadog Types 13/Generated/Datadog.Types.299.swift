public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineCustomProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var remaps: [Datadog.ObservabilityPipelineCustomProcessorRemap]
        public let type: Datadog.ObservabilityPipelineCustomProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, remaps: [Datadog.ObservabilityPipelineCustomProcessorRemap], displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.remaps = remaps
            self.displayName = displayName
            self.type = .customProcessor
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            remaps: [Datadog.ObservabilityPipelineCustomProcessorRemap],
            type: Datadog.ObservabilityPipelineCustomProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.remaps = remaps
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineCustomProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineCustomProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customProcessor = "custom_processor"
    }
}
