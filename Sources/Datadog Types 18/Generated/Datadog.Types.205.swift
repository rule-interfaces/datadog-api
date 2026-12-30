public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsGraphQueryCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var interval: Int64?
        public var metric: String?
        public var target: Datadog.ProductAnalyticsJourneyTarget?

        public init(aggregation: String, interval: Int64? = nil, metric: String? = nil, target: Datadog.ProductAnalyticsJourneyTarget? = nil) {
            self.aggregation = aggregation
            self.interval = interval
            self.metric = metric
            self.target = target
        }
    }
}
