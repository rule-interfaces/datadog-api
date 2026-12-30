public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptVersionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsPromptVersionListData]

        public init(data: [Datadog.LLMObsPromptVersionListData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LLMObsPromptData]

        public init(data: [Datadog.LLMObsPromptData]) {
            self.data = data
        }
    }
}
