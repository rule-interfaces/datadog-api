public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostRecommendationData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CostRecommendationData.TypeValue
        public var attributes: Datadog.CostRecommendationDataAttributes?
        public var id: String?

        public init(attributes: Datadog.CostRecommendationDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .recommendation
        }

        private init(type: Datadog.CostRecommendationData.TypeValue, attributes: Datadog.CostRecommendationDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CostRecommendationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostRecommendationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommendation
    }
}
