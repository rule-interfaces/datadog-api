public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigPromptToolCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String?
        public var id: String?
        public var name: String?
        public var type: String?

        public init(arguments: String? = nil, id: String? = nil, name: String? = nil, type: String? = nil) {
            self.arguments = arguments
            self.id = id
            self.name = name
            self.type = type
        }
    }
}
