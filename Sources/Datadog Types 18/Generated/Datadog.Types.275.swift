public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricEnrichmentTableFileKey: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var source: Datadog.ObservabilityPipelineMetricEnrichmentTableLookupSource

        public init(column: String, source: Datadog.ObservabilityPipelineMetricEnrichmentTableLookupSource) {
            self.column = column
            self.source = source
        }
    }
}
