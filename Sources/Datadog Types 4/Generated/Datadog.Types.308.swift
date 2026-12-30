public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptChatMessage: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var role: String

        public init(content: String, role: String) {
            self.content = content
            self.role = role
        }
    }
}
