public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigPromptToolResult: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var result: String?
        public var toolId: String?
        public var type: String?

        public init(name: String? = nil, result: String? = nil, toolId: String? = nil, type: String? = nil) {
            self.name = name
            self.result = result
            self.toolId = toolId
            self.type = type
        }
    }
}
