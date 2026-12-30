public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightAuditCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var interval: Int64
        public var metric: String
        public var rollup: String?

        public init(aggregation: String, interval: Int64, metric: String, rollup: String? = nil) {
            self.aggregation = aggregation
            self.interval = interval
            self.metric = metric
            self.rollup = rollup
        }
    }
}
