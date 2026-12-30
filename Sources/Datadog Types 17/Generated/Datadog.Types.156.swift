public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTopicsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsTopicsResponseAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsTopicsResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsTopicsResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .getTopicsResponse
        }

        private init(attributes: Datadog.LLMObsPatternsTopicsResponseAttributes, id: String, type: Datadog.LLMObsPatternsTopicsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsTopicsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsTopicsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getTopicsResponse = "get_topics_response"
    }
}
