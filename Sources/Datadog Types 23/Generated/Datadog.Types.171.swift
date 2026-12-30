public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RecommendationsAggregateResponseAttributes
        public var id: String
        public let type: Datadog.RecommendationsAggregateResponseData.TypeValue

        public init(attributes: Datadog.RecommendationsAggregateResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .recommendationsAggregate
        }

        private init(attributes: Datadog.RecommendationsAggregateResponseAttributes, id: String, type: Datadog.RecommendationsAggregateResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RecommendationsAggregateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RecommendationsAggregateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommendationsAggregate = "recommendations_aggregate"
    }
}
