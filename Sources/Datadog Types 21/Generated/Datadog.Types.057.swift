public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTopicsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsTopicsResponseData

        public init(data: Datadog.LLMObsPatternsTopicsResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetDraftStateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDatasetDraftStateData

        public init(data: Datadog.LLMObsDatasetDraftStateData) {
            self.data = data
        }
    }
}
