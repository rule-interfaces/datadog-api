public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTemplatesResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsTemplatesResponseAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsTemplatesResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsTemplatesResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .listTopicDiscoveryTemplatesResponse
        }

        private init(attributes: Datadog.LLMObsPatternsTemplatesResponseAttributes, id: String, type: Datadog.LLMObsPatternsTemplatesResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsTemplatesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsTemplatesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listTopicDiscoveryTemplatesResponse = "list_topic_discovery_templates_response"
    }
}
