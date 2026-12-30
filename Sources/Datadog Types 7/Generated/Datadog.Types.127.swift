import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetDependentsAttributes: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        @Named("datasetId")
        public var datasetId: String
        public var ids: [String]
        public var resourceType: String

        public init(count: Int64, datasetId: String, ids: [String], resourceType: String) {
            self.count = count
            self.datasetId = datasetId
            self.ids = ids
            self.resourceType = resourceType
        }
    }
}
