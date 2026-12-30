public import Datadog_Types_1
public import Datadog_Types_5
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyUsageAttributionMetadata: Hashable, Sendable, JSON.Coded {
        public var aggregates: [Datadog.UsageAttributionAggregatesBody]?
        public var pagination: Datadog.MonthlyUsageAttributionPagination?

        public init(aggregates: [Datadog.UsageAttributionAggregatesBody]? = nil, pagination: Datadog.MonthlyUsageAttributionPagination? = nil) {
            self.aggregates = aggregates
            self.pagination = pagination
        }
    }
}
