public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCreatePromptResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsCreatePromptResponseDataAttributes
        public var id: String
        public let type: Datadog.LLMObsCreatePromptResponseData.TypeValue

        public init(attributes: Datadog.LLMObsCreatePromptResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .promptTemplates
        }

        private init(attributes: Datadog.LLMObsCreatePromptResponseDataAttributes, id: String, type: Datadog.LLMObsCreatePromptResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsCreatePromptResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsCreatePromptResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplates = "prompt-templates"
    }
}
