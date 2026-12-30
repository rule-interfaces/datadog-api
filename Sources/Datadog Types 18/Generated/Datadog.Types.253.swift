public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsOccurrenceQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.ProductAnalyticsOccurrenceQuery.DataSource
        public var search: Datadog.ProductAnalyticsOccurrenceSearch

        public init(search: Datadog.ProductAnalyticsOccurrenceSearch) {
            self.search = search
            self.dataSource = .productAnalyticsOccurrence
        }

        private init(dataSource: Datadog.ProductAnalyticsOccurrenceQuery.DataSource, search: Datadog.ProductAnalyticsOccurrenceSearch) {
            self.dataSource = dataSource
            self.search = search
        }
    }
}

extension Datadog.ProductAnalyticsOccurrenceQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsOccurrenceQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalyticsOccurrence = "product_analytics_occurrence"
    }
}
