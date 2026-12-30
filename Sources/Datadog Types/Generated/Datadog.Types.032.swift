public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptVersionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPromptVersionData

        public init(data: Datadog.LLMObsPromptVersionData) {
            self.data = data
        }
    }
}
