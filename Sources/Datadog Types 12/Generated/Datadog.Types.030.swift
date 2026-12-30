public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsUpdatePromptData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsUpdatePromptDataAttributes
        public let type: Datadog.LLMObsUpdatePromptData.TypeValue

        public init(attributes: Datadog.LLMObsUpdatePromptDataAttributes) {
            self.attributes = attributes
            self.type = .promptTemplates
        }

        private init(attributes: Datadog.LLMObsUpdatePromptDataAttributes, type: Datadog.LLMObsUpdatePromptData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsUpdatePromptData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsUpdatePromptData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplates = "prompt-templates"
    }
}
