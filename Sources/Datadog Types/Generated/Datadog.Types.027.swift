public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotatedInteractionsDataResponse

        public init(data: Datadog.LLMObsAnnotatedInteractionsDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotatedInteractionDataResponse

        public init(data: Datadog.LLMObsAnnotatedInteractionDataResponse) {
            self.data = data
        }
    }
}
