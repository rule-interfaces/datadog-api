public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightAuditQuery: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.GovernanceInsightAuditCompute
        public var indexes: [String]
        public var query: String
        public var source: String

        public init(compute: Datadog.GovernanceInsightAuditCompute, indexes: [String], query: String, source: String) {
            self.compute = compute
            self.indexes = indexes
            self.query = query
            self.source = source
        }
    }
}
