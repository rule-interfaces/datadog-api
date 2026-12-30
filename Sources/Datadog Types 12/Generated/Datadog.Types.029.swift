public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsUpdatePromptVersionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsUpdatePromptVersionDataAttributes
        public let type: Datadog.LLMObsUpdatePromptVersionData.TypeValue

        public init(attributes: Datadog.LLMObsUpdatePromptVersionDataAttributes) {
            self.attributes = attributes
            self.type = .promptTemplateVersions
        }

        private init(attributes: Datadog.LLMObsUpdatePromptVersionDataAttributes, type: Datadog.LLMObsUpdatePromptVersionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsUpdatePromptVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsUpdatePromptVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplateVersions = "prompt-template-versions"
    }
}
