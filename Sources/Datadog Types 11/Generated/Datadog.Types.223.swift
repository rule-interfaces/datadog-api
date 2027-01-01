public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightEventQuery: Hashable, Sendable, JSON.Coded {
        public var indexes: [String]
        public var query: String
        public var compute: Datadog.GovernanceInsightEventCompute?

        public init(indexes: [String], query: String, compute: Datadog.GovernanceInsightEventCompute? = nil) {
            self.indexes = indexes
            self.query = query
            self.compute = compute
        }
    }
}
