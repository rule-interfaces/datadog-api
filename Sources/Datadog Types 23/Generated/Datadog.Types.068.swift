public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordsMutationResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsDatasetRecordsMutationData]

        public init(data: [Datadog.LLMObsDatasetRecordsMutationData]) {
            self.data = data
        }
    }
}
