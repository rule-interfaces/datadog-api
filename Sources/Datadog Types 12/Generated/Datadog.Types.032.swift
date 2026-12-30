public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTriggerRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsTriggerRequestAttributes
        public let type: Datadog.LLMObsPatternsTriggerRequestData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsTriggerRequestAttributes) {
            self.attributes = attributes
            self.type = .topicDiscovery
        }

        private init(attributes: Datadog.LLMObsPatternsTriggerRequestAttributes, type: Datadog.LLMObsPatternsTriggerRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsTriggerRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsTriggerRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topicDiscovery = "topic_discovery"
    }
}
