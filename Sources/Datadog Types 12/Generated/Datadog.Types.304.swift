public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanMessage: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var id: String?
        public var role: String?
        public var toolCalls: [Datadog.LLMObsSpanToolCall]?
        public var toolResults: [Datadog.LLMObsSpanToolResult]?

        public init(content: String? = nil, id: String? = nil, role: String? = nil, toolCalls: [Datadog.LLMObsSpanToolCall]? = nil, toolResults: [Datadog.LLMObsSpanToolResult]? = nil) {
            self.content = content
            self.id = id
            self.role = role
            self.toolCalls = toolCalls
            self.toolResults = toolResults
        }
    }
}
