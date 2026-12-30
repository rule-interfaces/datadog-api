public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsProjectResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsProjectDataResponse

        public init(data: Datadog.LLMObsProjectDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeletedPromptResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsDeletedPromptData

        public init(data: Datadog.LLMObsDeletedPromptData) {
            self.data = data
        }
    }
}
