public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAggregateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var groupBy: Datadog.CaseAggregateGroupBy
        public var queryFilter: String

        public init(groupBy: Datadog.CaseAggregateGroupBy, queryFilter: String) {
            self.groupBy = groupBy
            self.queryFilter = queryFilter
        }
    }
}
