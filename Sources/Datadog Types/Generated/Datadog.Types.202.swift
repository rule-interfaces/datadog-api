public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOcsfMapperProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var mappings: [Datadog.ObservabilityPipelineOcsfMapperProcessorMapping]
        public let type: Datadog.ObservabilityPipelineOcsfMapperProcessor.TypeValue
        public var displayName: String?
        public var keepUnmatched: Bool?

        public init(enabled: Bool, id: String, include: String, mappings: [Datadog.ObservabilityPipelineOcsfMapperProcessorMapping], displayName: String? = nil, keepUnmatched: Bool? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.mappings = mappings
            self.displayName = displayName
            self.keepUnmatched = keepUnmatched
            self.type = .ocsfMapper
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            mappings: [Datadog.ObservabilityPipelineOcsfMapperProcessorMapping],
            type: Datadog.ObservabilityPipelineOcsfMapperProcessor.TypeValue,
            displayName: String?,
            keepUnmatched: Bool?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.mappings = mappings
            self.type = type
            self.displayName = displayName
            self.keepUnmatched = keepUnmatched
        }
    }
}

extension Datadog.ObservabilityPipelineOcsfMapperProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineOcsfMapperProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ocsfMapper = "ocsf_mapper"
    }
}
