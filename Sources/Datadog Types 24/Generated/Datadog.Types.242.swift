public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_23
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyListQuery: Hashable, Sendable, JSON.Coded {
        public var search: Datadog.ProductAnalyticsJourneySearch
        public var computedColumns: [Datadog.ProductAnalyticsJourneyComputedColumn]?
        public var conversionType: Datadog.ProductAnalyticsJourneyListQuery.ConversionType?
        public var entityColumns: [String]?
        public var entityFilters: String?
        public var groupBy: [Datadog.ProductAnalyticsGraphQueryGroupBy]?
        public var limit: Int64?
        public var sort: Datadog.ProductAnalyticsJourneyListSort?
        public var target: Datadog.ProductAnalyticsJourneyTarget?

        public init(
            search: Datadog.ProductAnalyticsJourneySearch,
            computedColumns: [Datadog.ProductAnalyticsJourneyComputedColumn]? = nil,
            conversionType: Datadog.ProductAnalyticsJourneyListQuery.ConversionType? = nil,
            entityColumns: [String]? = nil,
            entityFilters: String? = nil,
            groupBy: [Datadog.ProductAnalyticsGraphQueryGroupBy]? = nil,
            limit: Int64? = nil,
            sort: Datadog.ProductAnalyticsJourneyListSort? = nil,
            target: Datadog.ProductAnalyticsJourneyTarget? = nil
        ) {
            self.search = search
            self.computedColumns = computedColumns
            self.conversionType = conversionType
            self.entityColumns = entityColumns
            self.entityFilters = entityFilters
            self.groupBy = groupBy
            self.limit = limit
            self.sort = sort
            self.target = target
        }
    }
}

extension Datadog.ProductAnalyticsJourneyListQuery.ConversionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversion": .conversion
            case "drop-off": .dropOff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversion: "conversion"
        case .dropOff: "drop-off"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsJourneyListQuery {
    public enum ConversionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversion
        case dropOff
        case other(String)
    }
}
