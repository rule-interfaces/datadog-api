public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceContentValue: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var toolCall: Datadog.LLMObsInferenceToolCall?
        public var toolCallResult: Datadog.LLMObsInferenceToolResult?

        public init(text: String? = nil, toolCall: Datadog.LLMObsInferenceToolCall? = nil, toolCallResult: Datadog.LLMObsInferenceToolResult? = nil) {
            self.text = text
            self.toolCall = toolCall
            self.toolCallResult = toolCallResult
        }
    }
}
