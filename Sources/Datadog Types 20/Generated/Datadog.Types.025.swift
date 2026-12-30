public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_16
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpUcConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GcpUcConfigResponseData?

        public init(data: Datadog.GcpUcConfigResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostRecommendationArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostRecommendationData]
        public var meta: Datadog.RecommendationsPageMeta?

        public init(data: [Datadog.CostRecommendationData], meta: Datadog.RecommendationsPageMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
