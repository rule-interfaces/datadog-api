public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsCustomEvalConfigAttributes
        public var id: String
        public let type: Datadog.LLMObsCustomEvalConfigData.TypeValue

        public init(attributes: Datadog.LLMObsCustomEvalConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .evaluatorConfig
        }

        private init(attributes: Datadog.LLMObsCustomEvalConfigAttributes, id: String, type: Datadog.LLMObsCustomEvalConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsCustomEvalConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evaluatorConfig = "evaluator_config"
    }
}
