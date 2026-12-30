public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RecommendationsAggregateRequestAttributes
        public let type: Datadog.RecommendationsAggregateRequestData.TypeValue

        public init(attributes: Datadog.RecommendationsAggregateRequestAttributes) {
            self.attributes = attributes
            self.type = .recommendationsAggregateRequest
        }

        private init(attributes: Datadog.RecommendationsAggregateRequestAttributes, type: Datadog.RecommendationsAggregateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RecommendationsAggregateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RecommendationsAggregateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommendationsAggregateRequest = "recommendations_aggregate_request"
    }
}
