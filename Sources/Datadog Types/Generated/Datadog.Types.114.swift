public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFormulaJourneyRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var query: Datadog.ProductAnalyticsFormulaJourneyQuery
        public var to: Int64
        public var interval: Int64?

        public init(from: Int64, query: Datadog.ProductAnalyticsFormulaJourneyQuery, to: Int64, interval: Int64? = nil) {
            self.from = from
            self.query = query
            self.to = to
            self.interval = interval
        }
    }
}
