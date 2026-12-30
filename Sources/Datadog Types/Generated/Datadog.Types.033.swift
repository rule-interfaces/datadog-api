public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCreatePromptData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsCreatePromptDataAttributes
        public let type: Datadog.LLMObsCreatePromptData.TypeValue

        public init(attributes: Datadog.LLMObsCreatePromptDataAttributes) {
            self.attributes = attributes
            self.type = .promptTemplates
        }

        private init(attributes: Datadog.LLMObsCreatePromptDataAttributes, type: Datadog.LLMObsCreatePromptData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsCreatePromptData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsCreatePromptData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplates = "prompt-templates"
    }
}
