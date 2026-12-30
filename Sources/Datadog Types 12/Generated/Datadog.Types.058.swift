public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyCostAttributionMeta: Hashable, Sendable, JSON.Coded {
        public var aggregates: [Datadog.CostAttributionAggregatesBody]?
        public var pagination: Datadog.MonthlyCostAttributionPagination?

        public init(aggregates: [Datadog.CostAttributionAggregatesBody]? = nil, pagination: Datadog.MonthlyCostAttributionPagination? = nil) {
            self.aggregates = aggregates
            self.pagination = pagination
        }
    }
}
