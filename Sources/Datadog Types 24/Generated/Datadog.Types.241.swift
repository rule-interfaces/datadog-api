public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_23
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyFunnelQuery: Hashable, Sendable, JSON.Coded {
        public var search: Datadog.ProductAnalyticsJourneySearch
        public var compute: Datadog.ProductAnalyticsJourneyFunnelCompute?
        public var groupBy: [Datadog.ProductAnalyticsGraphQueryGroupBy]?

        public init(search: Datadog.ProductAnalyticsJourneySearch, compute: Datadog.ProductAnalyticsJourneyFunnelCompute? = nil, groupBy: [Datadog.ProductAnalyticsGraphQueryGroupBy]? = nil) {
            self.search = search
            self.compute = compute
            self.groupBy = groupBy
        }
    }
}
