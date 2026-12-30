public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyListRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: Datadog.ProductAnalyticsJourneyListQuery
        public var to: Int64

        public init(from: Int64, query: Datadog.ProductAnalyticsJourneyListQuery, to: Int64) {
            self.from = from
            self.query = query
            self.to = to
        }
    }
}
