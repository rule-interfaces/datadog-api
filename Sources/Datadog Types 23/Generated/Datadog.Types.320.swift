public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var referenceTable: Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTable
        public let type: Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, referenceTable: Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTable, displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.referenceTable = referenceTable
            self.displayName = displayName
            self.type = .enrichmentTable
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            referenceTable: Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTable,
            type: Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.referenceTable = referenceTable
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceTableProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enrichmentTable = "enrichment_table"
    }
}
