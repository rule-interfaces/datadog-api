public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsUtilizationScalarResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsUtilizationScalarResponseData

        public init(data: Datadog.CommitmentsUtilizationScalarResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RecommendationsAggregateResponseData
        public var meta: Datadog.RecommendationsAggregateResponseMeta

        public init(data: Datadog.RecommendationsAggregateResponseData, meta: Datadog.RecommendationsAggregateResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
