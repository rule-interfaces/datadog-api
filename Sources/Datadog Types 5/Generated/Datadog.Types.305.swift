public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableReferenceTable: Hashable, Sendable, JSON.Coded {
        public var keyField: String
        public var tableId: String
        public var appKeyKey: String?
        public var columns: [String]?

        public init(keyField: String, tableId: String, appKeyKey: String? = nil, columns: [String]? = nil) {
            self.keyField = keyField
            self.tableId = tableId
            self.appKeyKey = appKeyKey
            self.columns = columns
        }
    }
}
