public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptSDKData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPromptSDKDataAttributes
        public var id: String
        public let type: Datadog.LLMObsPromptSDKData.TypeValue

        public init(attributes: Datadog.LLMObsPromptSDKDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .promptTemplates
        }

        private init(attributes: Datadog.LLMObsPromptSDKDataAttributes, id: String, type: Datadog.LLMObsPromptSDKData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPromptSDKData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPromptSDKData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case promptTemplates = "prompt-templates"
    }
}
