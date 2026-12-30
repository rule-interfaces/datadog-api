public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsDatasetRecordDataResponse]
        public var meta: Datadog.LLMObsCursorMeta?

        public init(data: [Datadog.LLMObsDatasetRecordDataResponse], meta: Datadog.LLMObsCursorMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
