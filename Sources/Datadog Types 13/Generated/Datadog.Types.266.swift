public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsEventQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.ProductAnalyticsEventQuery.DataSource
        public var search: Datadog.ProductAnalyticsEventSearch

        public init(search: Datadog.ProductAnalyticsEventSearch) {
            self.search = search
            self.dataSource = .productAnalytics
        }

        private init(dataSource: Datadog.ProductAnalyticsEventQuery.DataSource, search: Datadog.ProductAnalyticsEventSearch) {
            self.dataSource = dataSource
            self.search = search
        }
    }
}

extension Datadog.ProductAnalyticsEventQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsEventQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalytics = "product_analytics"
    }
}
