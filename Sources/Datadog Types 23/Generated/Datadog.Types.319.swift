public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricEnrichmentTableFileProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var file: Datadog.ObservabilityPipelineMetricEnrichmentTableFile
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineMetricEnrichmentTableFileProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, file: Datadog.ObservabilityPipelineMetricEnrichmentTableFile, id: String, include: String, displayName: String? = nil) {
            self.enabled = enabled
            self.file = file
            self.id = id
            self.include = include
            self.displayName = displayName
            self.type = .enrichmentTable
        }

        private init(
            enabled: Bool,
            file: Datadog.ObservabilityPipelineMetricEnrichmentTableFile,
            id: String,
            include: String,
            type: Datadog.ObservabilityPipelineMetricEnrichmentTableFileProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.file = file
            self.id = id
            self.include = include
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableFileProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableFileProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enrichmentTable = "enrichment_table"
    }
}
