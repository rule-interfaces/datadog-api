public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPromptDataAttributes
        public var id: String
        public let type: Datadog.LLMObsPromptData.TypeValue

        public init(attributes: Datadog.LLMObsPromptDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .promptTemplates
        }

        private init(attributes: Datadog.LLMObsPromptDataAttributes, id: String, type: Datadog.LLMObsPromptData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPromptData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPromptData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplates = "prompt-templates"
    }
}
