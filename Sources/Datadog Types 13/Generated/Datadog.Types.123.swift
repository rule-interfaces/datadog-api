public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateGroupBy: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var limit: Int64?
        public var missing: String?
        public var sort: Datadog.RecommendationsAggregateSort?
        public var total: Bool?

        public init(expression: String, limit: Int64? = nil, missing: String? = nil, sort: Datadog.RecommendationsAggregateSort? = nil, total: Bool? = nil) {
            self.expression = expression
            self.limit = limit
            self.missing = missing
            self.sort = sort
            self.total = total
        }
    }
}
