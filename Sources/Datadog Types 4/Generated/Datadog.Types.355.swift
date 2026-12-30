public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyMapGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var valueFilters: [String]
        public var source: Datadog.JourneyMapGroupBy.Source?

        public init(facet: String, valueFilters: [String], source: Datadog.JourneyMapGroupBy.Source? = nil) {
            self.facet = facet
            self.valueFilters = valueFilters
            self.source = source
        }
    }
}

extension Datadog.JourneyMapGroupBy.Source {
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

extension Datadog.JourneyMapGroupBy {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productAnalyticsAudienceFiltersUsers
        case productAnalyticsAudienceFiltersAccounts
        case other(String)
    }
}
