public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptVersionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPromptVersionDataAttributes
        public var id: String
        public let type: Datadog.LLMObsPromptVersionData.TypeValue

        public init(attributes: Datadog.LLMObsPromptVersionDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .promptTemplateVersions
        }

        private init(attributes: Datadog.LLMObsPromptVersionDataAttributes, id: String, type: Datadog.LLMObsPromptVersionData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPromptVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPromptVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplateVersions = "prompt-template-versions"
    }
}
