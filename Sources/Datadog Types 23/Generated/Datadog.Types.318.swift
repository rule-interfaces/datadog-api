public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionRetentionQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var compute: Datadog.RetentionCompute
        public let dataSource: Datadog.FormulaAndFunctionRetentionQueryDefinition.DataSource
        public var name: String
        public var search: Datadog.RetentionSearch
        public var groupBy: [Datadog.RetentionGroupBy]?

        public init(compute: Datadog.RetentionCompute, name: String, search: Datadog.RetentionSearch, groupBy: [Datadog.RetentionGroupBy]? = nil) {
            self.compute = compute
            self.name = name
            self.search = search
            self.groupBy = groupBy
            self.dataSource = .productAnalyticsRetention
        }

        private init(
            compute: Datadog.RetentionCompute,
            dataSource: Datadog.FormulaAndFunctionRetentionQueryDefinition.DataSource,
            name: String,
            search: Datadog.RetentionSearch,
            groupBy: [Datadog.RetentionGroupBy]?
        ) {
            self.compute = compute
            self.dataSource = dataSource
            self.name = name
            self.search = search
            self.groupBy = groupBy
        }
    }
}

extension Datadog.FormulaAndFunctionRetentionQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionRetentionQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAnalyticsRetention = "product_analytics_retention"
    }
}
