public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsGraphQueryGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var limit: Int64?
        public var shouldExcludeMissing: Bool?
        public var sort: Datadog.ProductAnalyticsGroupBySort?
        public var source: Datadog.ProductAnalyticsGraphQueryGroupBy.Source?
        public var target: Datadog.ProductAnalyticsJourneyTarget?
        public var valueFilters: [String]?

        public init(
            facet: String,
            limit: Int64? = nil,
            shouldExcludeMissing: Bool? = nil,
            sort: Datadog.ProductAnalyticsGroupBySort? = nil,
            source: Datadog.ProductAnalyticsGraphQueryGroupBy.Source? = nil,
            target: Datadog.ProductAnalyticsJourneyTarget? = nil,
            valueFilters: [String]? = nil
        ) {
            self.facet = facet
            self.limit = limit
            self.shouldExcludeMissing = shouldExcludeMissing
            self.sort = sort
            self.source = source
            self.target = target
            self.valueFilters = valueFilters
        }
    }
}

extension Datadog.ProductAnalyticsGraphQueryGroupBy.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "product_analytics_audience_filters.users": .productAnalyticsAudienceFiltersUsers
            case "product_analytics_audience_filters.accounts": .productAnalyticsAudienceFiltersAccounts
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productAnalyticsAudienceFiltersUsers: "product_analytics_audience_filters.users"
        case .productAnalyticsAudienceFiltersAccounts: "product_analytics_audience_filters.accounts"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsGraphQueryGroupBy {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productAnalyticsAudienceFiltersUsers
        case productAnalyticsAudienceFiltersAccounts
        case other(String)
    }
}
