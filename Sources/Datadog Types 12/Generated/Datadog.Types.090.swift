public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeletedPromptData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeletedPromptDataAttributes
        public var id: String
        public let type: Datadog.LLMObsDeletedPromptData.TypeValue

        public init(attributes: Datadog.LLMObsDeletedPromptDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .promptTemplates
        }

        private init(attributes: Datadog.LLMObsDeletedPromptDataAttributes, id: String, type: Datadog.LLMObsDeletedPromptData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeletedPromptData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeletedPromptData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplates = "prompt-templates"
    }
}
