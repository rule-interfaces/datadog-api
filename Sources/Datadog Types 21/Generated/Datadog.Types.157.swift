public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsRunsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsRunsResponseAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsRunsResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsRunsResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .listTopicDiscoveryRunsResponse
        }

        private init(attributes: Datadog.LLMObsPatternsRunsResponseAttributes, id: String, type: Datadog.LLMObsPatternsRunsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsRunsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsRunsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listTopicDiscoveryRunsResponse = "list_topic_discovery_runs_response"
    }
}
