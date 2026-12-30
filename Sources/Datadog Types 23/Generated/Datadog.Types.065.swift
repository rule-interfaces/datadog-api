public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptSDKResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPromptSDKData

        public init(data: Datadog.LLMObsPromptSDKData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsRunsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsRunsResponseData

        public init(data: Datadog.LLMObsPatternsRunsResponseData) {
            self.data = data
        }
    }
}
