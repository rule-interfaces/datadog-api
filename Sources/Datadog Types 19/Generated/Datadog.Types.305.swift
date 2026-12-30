public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionCohortCriteria: Hashable, Sendable, JSON.Coded {
        public var baseQuery: Datadog.V1ProductAnalyticsBaseQuery
        public var timeInterval: Datadog.RetentionCohortCriteriaTimeInterval

        public init(baseQuery: Datadog.V1ProductAnalyticsBaseQuery, timeInterval: Datadog.RetentionCohortCriteriaTimeInterval) {
            self.baseQuery = baseQuery
            self.timeInterval = timeInterval
        }
    }
}
