public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceMessage: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var contents: [Datadog.LLMObsInferenceContent]?
        public var id: String?
        public var role: String?
        public var toolCalls: [Datadog.LLMObsInferenceToolCall]?
        public var toolResults: [Datadog.LLMObsInferenceToolResult]?

        public init(
            content: String? = nil,
            contents: [Datadog.LLMObsInferenceContent]? = nil,
            id: String? = nil,
            role: String? = nil,
            toolCalls: [Datadog.LLMObsInferenceToolCall]? = nil,
            toolResults: [Datadog.LLMObsInferenceToolResult]? = nil
        ) {
            self.content = content
            self.contents = contents
            self.id = id
            self.role = role
            self.toolCalls = toolCalls
            self.toolResults = toolResults
        }
    }
}
