public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigPromptContentValue: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var toolCall: Datadog.LLMObsCustomEvalConfigPromptToolCall?
        public var toolCallResult: Datadog.LLMObsCustomEvalConfigPromptToolResult?

        public init(text: String? = nil, toolCall: Datadog.LLMObsCustomEvalConfigPromptToolCall? = nil, toolCallResult: Datadog.LLMObsCustomEvalConfigPromptToolResult? = nil) {
            self.text = text
            self.toolCall = toolCall
            self.toolCallResult = toolCallResult
        }
    }
}
