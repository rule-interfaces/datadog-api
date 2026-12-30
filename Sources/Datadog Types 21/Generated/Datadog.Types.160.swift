public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordsMutationData: Hashable, Sendable, JSON.Coded {
        public var records: [Datadog.LLMObsDatasetRecordDataResponse]

        public init(records: [Datadog.LLMObsDatasetRecordDataResponse]) {
            self.records = records
        }
    }
}
