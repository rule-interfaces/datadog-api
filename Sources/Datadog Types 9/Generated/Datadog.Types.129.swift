public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiPromptResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiPromptResponseAttributes
        public var id: String
        public let type: Datadog.AiPromptResponseData.TypeValue

        public init(attributes: Datadog.AiPromptResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .aiPrompt
        }

        private init(attributes: Datadog.AiPromptResponseAttributes, id: String, type: Datadog.AiPromptResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiPromptResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiPromptResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiPrompt = "ai_prompt"
    }
}
