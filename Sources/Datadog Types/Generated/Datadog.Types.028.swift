public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueInteractionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationQueueInteractionsDataResponse

        public init(data: Datadog.LLMObsAnnotationQueueInteractionsDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsCustomEvalConfigData]

        public init(data: [Datadog.LLMObsCustomEvalConfigData]) {
            self.data = data
        }
    }
}
