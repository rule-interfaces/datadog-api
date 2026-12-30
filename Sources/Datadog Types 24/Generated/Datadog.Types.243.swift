public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyScalarQuery: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.ProductAnalyticsJourneyScalarCompute
        public var search: Datadog.ProductAnalyticsJourneySearch
        public var groupBy: [Datadog.ProductAnalyticsGraphQueryGroupBy]?
        public var queryId: String?

        public init(
            compute: Datadog.ProductAnalyticsJourneyScalarCompute,
            search: Datadog.ProductAnalyticsJourneySearch,
            groupBy: [Datadog.ProductAnalyticsGraphQueryGroupBy]? = nil,
            queryId: String? = nil
        ) {
            self.compute = compute
            self.search = search
            self.groupBy = groupBy
            self.queryId = queryId
        }
    }
}
