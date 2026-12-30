public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptAuthoringMessagesTemplate: Hashable, Sendable, JSON.Coded {
        public var messages: [Datadog.LLMObsPromptAuthoringItem]

        public init(messages: [Datadog.LLMObsPromptAuthoringItem]) {
            self.messages = messages
        }
    }
}
