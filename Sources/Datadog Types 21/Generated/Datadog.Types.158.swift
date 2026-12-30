public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTopicsWithClusteredPointsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsTopicsWithClusteredPointsResponseAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsTopicsWithClusteredPointsResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsTopicsWithClusteredPointsResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .getTopicsWithClusterPointsResponse
        }

        private init(attributes: Datadog.LLMObsPatternsTopicsWithClusteredPointsResponseAttributes, id: String, type: Datadog.LLMObsPatternsTopicsWithClusteredPointsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsTopicsWithClusteredPointsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsTopicsWithClusteredPointsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getTopicsWithClusterPointsResponse = "get_topics_with_cluster_points_response"
    }
}
