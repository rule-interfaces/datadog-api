public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsConfigAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsConfigResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .topicDiscoveryConfigs
        }

        private init(attributes: Datadog.LLMObsPatternsConfigAttributes, id: String, type: Datadog.LLMObsPatternsConfigResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsConfigResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsConfigResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topicDiscoveryConfigs = "topic_discovery_configs"
    }
}
