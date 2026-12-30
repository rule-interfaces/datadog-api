public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionReturnCriteria: Hashable, Sendable, JSON.Coded {
        public var baseQuery: Datadog.ProductAnalyticsBaseQuery
        public var timeInterval: Datadog.ProductAnalyticsRetentionTimeInterval?

        public init(baseQuery: Datadog.ProductAnalyticsBaseQuery, timeInterval: Datadog.ProductAnalyticsRetentionTimeInterval? = nil) {
            self.baseQuery = baseQuery
            self.timeInterval = timeInterval
        }
    }
}
