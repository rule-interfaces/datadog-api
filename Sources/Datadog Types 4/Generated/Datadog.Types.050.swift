public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceToolCall: Hashable, Sendable, JSON.Coded {
        public var arguments: JSON?
        public var name: String?
        public var toolId: String?
        public var type: String?

        public init(arguments: JSON? = nil, name: String? = nil, toolId: String? = nil, type: String? = nil) {
            self.arguments = arguments
            self.name = name
            self.toolId = toolId
            self.type = type
        }
    }
}
