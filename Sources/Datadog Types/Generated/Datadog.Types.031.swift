public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCreatePromptVersionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsCreatePromptVersionDataAttributes
        public let type: Datadog.LLMObsCreatePromptVersionData.TypeValue

        public init(attributes: Datadog.LLMObsCreatePromptVersionDataAttributes) {
            self.attributes = attributes
            self.type = .promptTemplateVersions
        }

        private init(attributes: Datadog.LLMObsCreatePromptVersionDataAttributes, type: Datadog.LLMObsCreatePromptVersionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsCreatePromptVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsCreatePromptVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplateVersions = "prompt-template-versions"
    }
}
