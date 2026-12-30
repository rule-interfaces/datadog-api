public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCreatePromptResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsCreatePromptResponseData

        public init(data: Datadog.LLMObsCreatePromptResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPromptData

        public init(data: Datadog.LLMObsPromptData) {
            self.data = data
        }
    }
}
