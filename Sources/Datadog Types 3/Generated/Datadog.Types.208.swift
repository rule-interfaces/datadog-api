public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightMetricQuery: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var reducer: String
        public var source: String

        public init(query: String, reducer: String, source: String) {
            self.query = query
            self.reducer = reducer
            self.source = source
        }
    }
}
