public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTriggerResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsTriggerResponseAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsTriggerResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsTriggerResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .topicDiscoveryRun
        }

        private init(attributes: Datadog.LLMObsPatternsTriggerResponseAttributes, id: String, type: Datadog.LLMObsPatternsTriggerResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsTriggerResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsTriggerResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topicDiscoveryRun = "topic_discovery_run"
    }
}
