public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptVersionListData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPromptVersionListDataAttributes
        public var id: String
        public let type: Datadog.LLMObsPromptVersionListData.TypeValue

        public init(attributes: Datadog.LLMObsPromptVersionListDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .promptTemplateVersions
        }

        private init(attributes: Datadog.LLMObsPromptVersionListDataAttributes, id: String, type: Datadog.LLMObsPromptVersionListData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPromptVersionListData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPromptVersionListData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplateVersions = "prompt-template-versions"
    }
}
