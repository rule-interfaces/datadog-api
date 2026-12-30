public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetBatchUpdateDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var createNewVersion: Bool?
        public var deleteRecords: [String]?
        public var insertRecords: [Datadog.LLMObsDatasetBatchUpdateInsertRecord]?
        public var tags: [String]?
        public var updateRecords: [Datadog.LLMObsDatasetBatchUpdateUpdateRecord]?

        public init(
            createNewVersion: Bool? = nil,
            deleteRecords: [String]? = nil,
            insertRecords: [Datadog.LLMObsDatasetBatchUpdateInsertRecord]? = nil,
            tags: [String]? = nil,
            updateRecords: [Datadog.LLMObsDatasetBatchUpdateUpdateRecord]? = nil
        ) {
            self.createNewVersion = createNewVersion
            self.deleteRecords = deleteRecords
            self.insertRecords = insertRecords
            self.tags = tags
            self.updateRecords = updateRecords
        }
    }
}
