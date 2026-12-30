public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricEnrichmentTableReferenceTable: Hashable, Sendable, JSON.Coded {
        public var key: Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceKey
        public var tableId: String
        public var appKeyKey: String?
        public var columns: [String]?

        public init(key: Datadog.ObservabilityPipelineMetricEnrichmentTableReferenceKey, tableId: String, appKeyKey: String? = nil, columns: [String]? = nil) {
            self.key = key
            self.tableId = tableId
            self.appKeyKey = appKeyKey
            self.columns = columns
        }
    }
}
