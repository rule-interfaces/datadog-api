public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ClusterAutoscalingRecommendationAttributes
        public var id: String
        public let type: Datadog.ClusterAutoscalingRecommendationData.TypeValue

        public init(attributes: Datadog.ClusterAutoscalingRecommendationAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .recommendation
        }

        private init(attributes: Datadog.ClusterAutoscalingRecommendationAttributes, id: String, type: Datadog.ClusterAutoscalingRecommendationData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ClusterAutoscalingRecommendationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ClusterAutoscalingRecommendationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommendation
    }
}
