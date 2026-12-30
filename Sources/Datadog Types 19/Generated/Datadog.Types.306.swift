public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionReturnCriteria: Hashable, Sendable, JSON.Coded {
        public var baseQuery: Datadog.V1ProductAnalyticsBaseQuery
        public var timeInterval: Datadog.RetentionReturnCriteriaTimeInterval?

        public init(baseQuery: Datadog.V1ProductAnalyticsBaseQuery, timeInterval: Datadog.RetentionReturnCriteriaTimeInterval? = nil) {
            self.baseQuery = baseQuery
            self.timeInterval = timeInterval
        }
    }
}
