public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigPromptMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String?
        public var contents: [Datadog.LLMObsCustomEvalConfigPromptContent]?

        public init(role: String, content: String? = nil, contents: [Datadog.LLMObsCustomEvalConfigPromptContent]? = nil) {
            self.role = role
            self.content = content
            self.contents = contents
        }
    }
}
