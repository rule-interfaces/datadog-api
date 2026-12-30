public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var target: String
        public let type: Datadog.ObservabilityPipelineEnrichmentTableProcessor.TypeValue
        public var displayName: String?
        public var file: Datadog.ObservabilityPipelineEnrichmentTableFile?
        public var geoip: Datadog.ObservabilityPipelineEnrichmentTableGeoIp?
        public var referenceTable: Datadog.ObservabilityPipelineEnrichmentTableReferenceTable?

        public init(
            enabled: Bool,
            id: String,
            include: String,
            target: String,
            displayName: String? = nil,
            file: Datadog.ObservabilityPipelineEnrichmentTableFile? = nil,
            geoip: Datadog.ObservabilityPipelineEnrichmentTableGeoIp? = nil,
            referenceTable: Datadog.ObservabilityPipelineEnrichmentTableReferenceTable? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.target = target
            self.displayName = displayName
            self.file = file
            self.geoip = geoip
            self.referenceTable = referenceTable
            self.type = .enrichmentTable
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            target: String,
            type: Datadog.ObservabilityPipelineEnrichmentTableProcessor.TypeValue,
            displayName: String?,
            file: Datadog.ObservabilityPipelineEnrichmentTableFile?,
            geoip: Datadog.ObservabilityPipelineEnrichmentTableGeoIp?,
            referenceTable: Datadog.ObservabilityPipelineEnrichmentTableReferenceTable?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.target = target
            self.type = type
            self.displayName = displayName
            self.file = file
            self.geoip = geoip
            self.referenceTable = referenceTable
        }
    }
}

extension Datadog.ObservabilityPipelineEnrichmentTableProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineEnrichmentTableProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enrichmentTable = "enrichment_table"
    }
}
