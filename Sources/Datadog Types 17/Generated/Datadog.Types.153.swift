public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsConfigsResponseAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsConfigsResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsConfigsResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .listTopicDiscoveryConfigsResponse
        }

        private init(attributes: Datadog.LLMObsPatternsConfigsResponseAttributes, id: String, type: Datadog.LLMObsPatternsConfigsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsConfigsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsConfigsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listTopicDiscoveryConfigsResponse = "list_topic_discovery_configs_response"
    }
}
