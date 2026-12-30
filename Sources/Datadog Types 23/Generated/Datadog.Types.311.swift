public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_22
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsFunnelQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.ProductAnalyticsFunnelQuery.DataSource
        public var search: Datadog.UserJourneySearch
        public var compute: Datadog.ProductAnalyticsFunnelCompute?
        public var groupBy: [Datadog.ProductAnalyticsFunnelGroupBy]?
        public var subqueryId: String?

        public init(search: Datadog.UserJourneySearch, compute: Datadog.ProductAnalyticsFunnelCompute? = nil, groupBy: [Datadog.ProductAnalyticsFunnelGroupBy]? = nil, subqueryId: String? = nil) {
            self.search = search
            self.compute = compute
            self.groupBy = groupBy
            self.subqueryId = subqueryId
            self.dataSource = .productAnalyticsJourney
        }

        private init(
            dataSource: Datadog.ProductAnalyticsFunnelQuery.DataSource,
            search: Datadog.UserJourneySearch,
            compute: Datadog.ProductAnalyticsFunnelCompute?,
            groupBy: [Datadog.ProductAnalyticsFunnelGroupBy]?,
            subqueryId: String?
        ) {
            self.dataSource = dataSource
            self.search = search
            self.compute = compute
            self.groupBy = groupBy
            self.subqueryId = subqueryId
        }
    }
}

extension Datadog.ProductAnalyticsFunnelQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsFunnelQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalyticsJourney = "product_analytics_journey"
    }
}
