public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsCustomEvalConfigUpdateAttributes
        public let type: Datadog.LLMObsCustomEvalConfigUpdateData.TypeValue
        public var id: String?

        public init(attributes: Datadog.LLMObsCustomEvalConfigUpdateAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .evaluatorConfig
        }

        private init(attributes: Datadog.LLMObsCustomEvalConfigUpdateAttributes, type: Datadog.LLMObsCustomEvalConfigUpdateData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsCustomEvalConfigUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evaluatorConfig = "evaluator_config"
    }
}
