public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionQuery: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.RetentionCompute
        public let dataSource: Datadog.RetentionQuery.DataSource
        public var search: Datadog.RetentionSearch
        public var filters: Datadog.RetentionFilters?
        public var groupBy: [Datadog.RetentionGroupBy]?
        public var name: String?

        public init(compute: Datadog.RetentionCompute, search: Datadog.RetentionSearch, filters: Datadog.RetentionFilters? = nil, groupBy: [Datadog.RetentionGroupBy]? = nil, name: String? = nil) {
            self.compute = compute
            self.search = search
            self.filters = filters
            self.groupBy = groupBy
            self.name = name
            self.dataSource = .productAnalyticsRetention
        }

        private init(
            compute: Datadog.RetentionCompute,
            dataSource: Datadog.RetentionQuery.DataSource,
            search: Datadog.RetentionSearch,
            filters: Datadog.RetentionFilters?,
            groupBy: [Datadog.RetentionGroupBy]?,
            name: String?
        ) {
            self.compute = compute
            self.dataSource = dataSource
            self.search = search
            self.filters = filters
            self.groupBy = groupBy
            self.name = name
        }
    }
}

extension Datadog.RetentionQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.RetentionQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalyticsRetention = "product_analytics_retention"
    }
}
