public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsAnalyticsListRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: Datadog.ProductAnalyticsAnalyticsListQuery
        public var to: Int64

        public init(from: Int64, query: Datadog.ProductAnalyticsAnalyticsListQuery, to: Int64) {
            self.from = from
            self.query = query
            self.to = to
        }
    }
}
