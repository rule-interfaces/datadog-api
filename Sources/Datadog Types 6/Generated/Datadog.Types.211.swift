public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var interval: Int64?
        public var metric: String?

        public init(aggregation: String, interval: Int64? = nil, metric: String? = nil) {
            self.aggregation = aggregation
            self.interval = interval
            self.metric = metric
        }
    }
}
