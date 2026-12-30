public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAggregateGroupBy: Hashable, Sendable, JSON.Coded {
        public var groups: [String]
        public var limit: Int32

        public init(groups: [String], limit: Int32) {
            self.groups = groups
            self.limit = limit
        }
    }
}
