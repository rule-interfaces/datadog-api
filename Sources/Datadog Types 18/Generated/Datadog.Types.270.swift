public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableFileKeyItems: Hashable, Sendable, JSON.Coded {
        public var column: String
        public let comparison: Datadog.ObservabilityPipelineEnrichmentTableFileKeyItems.Comparison
        public var field: Datadog.ObservabilityPipelineEnrichmentTableFileKeyItemField

        public init(column: String, field: Datadog.ObservabilityPipelineEnrichmentTableFileKeyItemField) {
            self.column = column
            self.field = field
            self.comparison = .equals
        }

        private init(column: String, comparison: Datadog.ObservabilityPipelineEnrichmentTableFileKeyItems.Comparison, field: Datadog.ObservabilityPipelineEnrichmentTableFileKeyItemField) {
            self.column = column
            self.comparison = comparison
            self.field = field
        }
    }
}

extension Datadog.ObservabilityPipelineEnrichmentTableFileKeyItems.Comparison {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineEnrichmentTableFileKeyItems {
    public enum Comparison: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case equals
    }
}
