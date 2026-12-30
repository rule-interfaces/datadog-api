public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightEventCompute: Hashable, Sendable, JSON.Coded {
        public var aggregation: String
        public var interval: Int64

        public init(aggregation: String, interval: Int64) {
            self.aggregation = aggregation
            self.interval = interval
        }
    }
}
