public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ProductAnalyticsBaseQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.V1ProductAnalyticsBaseQuery.DataSource
        public var search: Datadog.ProductAnalyticsEventQuerySearch

        public init(search: Datadog.ProductAnalyticsEventQuerySearch) {
            self.search = search
            self.dataSource = .productAnalytics
        }

        private init(dataSource: Datadog.V1ProductAnalyticsBaseQuery.DataSource, search: Datadog.ProductAnalyticsEventQuerySearch) {
            self.dataSource = dataSource
            self.search = search
        }
    }
}

extension Datadog.V1ProductAnalyticsBaseQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.V1ProductAnalyticsBaseQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalytics = "product_analytics"
    }
}
