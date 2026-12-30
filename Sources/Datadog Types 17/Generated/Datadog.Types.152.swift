public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsClusteredPointsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsPatternsClusteredPointsResponseAttributes
        public var id: String
        public let type: Datadog.LLMObsPatternsClusteredPointsResponseData.TypeValue

        public init(attributes: Datadog.LLMObsPatternsClusteredPointsResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .clusteredPointsResponse
        }

        private init(attributes: Datadog.LLMObsPatternsClusteredPointsResponseAttributes, id: String, type: Datadog.LLMObsPatternsClusteredPointsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsPatternsClusteredPointsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPatternsClusteredPointsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clusteredPointsResponse = "clustered_points_response"
    }
}
