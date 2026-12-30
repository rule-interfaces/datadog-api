public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterAutoscalingRecommendationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ClusterAutoscalingRecommendationData]
        public var meta: Datadog.ClusterAutoscalingRecommendationsMeta?

        public init(data: [Datadog.ClusterAutoscalingRecommendationData], meta: Datadog.ClusterAutoscalingRecommendationsMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
