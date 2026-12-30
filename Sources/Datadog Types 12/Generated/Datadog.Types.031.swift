public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigUpsertRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsConfigUpsertRequestAttributes
        public let type: Datadog.LLMObsPatternsConfigUpsertRequestData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsConfigUpsertRequestAttributes) {
            self.attributes = attributes
            self.type = .topicDiscoveryConfigs
        }

        private init(attributes: Datadog.LLMObsPatternsConfigUpsertRequestAttributes, type: Datadog.LLMObsPatternsConfigUpsertRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsConfigUpsertRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsConfigUpsertRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topicDiscoveryConfigs = "topic_discovery_configs"
    }
}
