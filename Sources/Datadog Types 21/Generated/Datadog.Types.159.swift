public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var records: [Datadog.LLMObsDatasetRecordItem]
        public var deduplicate: Bool?

        public init(records: [Datadog.LLMObsDatasetRecordItem], deduplicate: Bool? = nil) {
            self.records = records
            self.deduplicate = deduplicate
        }
    }
}
