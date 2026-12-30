public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPCudMetadataConfig: Hashable, Sendable, JSON.Coded {
        public var datasetId: String
        public var projectId: String
        public var tableId: String

        public init(datasetId: String, projectId: String, tableId: String) {
            self.datasetId = datasetId
            self.projectId = projectId
            self.tableId = tableId
        }
    }
}
