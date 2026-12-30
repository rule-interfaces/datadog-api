public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionProductAnalyticsExtendedQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.ProductAnalyticsExtendedCompute
        public let dataSource: Datadog.FormulaAndFunctionProductAnalyticsExtendedQueryDefinition.DataSource
        public var name: String
        public var query: Datadog.V1ProductAnalyticsBaseQuery
        public var audienceFilters: Datadog.V1ProductAnalyticsAudienceFilters?
        public var groupBy: [Datadog.ProductAnalyticsExtendedGroupBy]?
        public var indexes: [String]?

        public init(
            compute: Datadog.ProductAnalyticsExtendedCompute,
            name: String,
            query: Datadog.V1ProductAnalyticsBaseQuery,
            audienceFilters: Datadog.V1ProductAnalyticsAudienceFilters? = nil,
            groupBy: [Datadog.ProductAnalyticsExtendedGroupBy]? = nil,
            indexes: [String]? = nil
        ) {
            self.compute = compute
            self.name = name
            self.query = query
            self.audienceFilters = audienceFilters
            self.groupBy = groupBy
            self.indexes = indexes
            self.dataSource = .productAnalyticsExtended
        }

        private init(
            compute: Datadog.ProductAnalyticsExtendedCompute,
            dataSource: Datadog.FormulaAndFunctionProductAnalyticsExtendedQueryDefinition.DataSource,
            name: String,
            query: Datadog.V1ProductAnalyticsBaseQuery,
            audienceFilters: Datadog.V1ProductAnalyticsAudienceFilters?,
            groupBy: [Datadog.ProductAnalyticsExtendedGroupBy]?,
            indexes: [String]?
        ) {
            self.compute = compute
            self.dataSource = dataSource
            self.name = name
            self.query = query
            self.audienceFilters = audienceFilters
            self.groupBy = groupBy
            self.indexes = indexes
        }
    }
}

extension Datadog.FormulaAndFunctionProductAnalyticsExtendedQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionProductAnalyticsExtendedQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalyticsExtended = "product_analytics_extended"
    }
}
