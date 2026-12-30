public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFormulaRetentionRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: Datadog.ProductAnalyticsFormulaRetentionQuery
        public var to: Int64
        public var excludeAnonymousTraffic: Bool?

        public init(from: Int64, query: Datadog.ProductAnalyticsFormulaRetentionQuery, to: Int64, excludeAnonymousTraffic: Bool? = nil) {
            self.from = from
            self.query = query
            self.to = to
            self.excludeAnonymousTraffic = excludeAnonymousTraffic
        }
    }
}
