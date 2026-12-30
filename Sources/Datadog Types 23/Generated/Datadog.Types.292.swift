public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionAggregateFilteredQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var baseQuery: Datadog.MonitorFormulaAndFunctionAggregateBaseQuery
        public let dataSource: Datadog.MonitorFormulaAndFunctionAggregateFilteredQueryDefinition.DataSource
        public var filterQuery: Datadog.MonitorFormulaAndFunctionAggregateFilterQuery
        public var filters: [Datadog.MonitorFormulaAndFunctionAggregateQueryFilter]
        public var compute: [Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute]?
        public var groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy]?
        public var name: String?

        public init(
            baseQuery: Datadog.MonitorFormulaAndFunctionAggregateBaseQuery,
            filterQuery: Datadog.MonitorFormulaAndFunctionAggregateFilterQuery,
            filters: [Datadog.MonitorFormulaAndFunctionAggregateQueryFilter],
            compute: [Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute]? = nil,
            groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy]? = nil,
            name: String? = nil
        ) {
            self.baseQuery = baseQuery
            self.filterQuery = filterQuery
            self.filters = filters
            self.compute = compute
            self.groupBy = groupBy
            self.name = name
            self.dataSource = .aggregateFilteredQuery
        }

        private init(
            baseQuery: Datadog.MonitorFormulaAndFunctionAggregateBaseQuery,
            dataSource: Datadog.MonitorFormulaAndFunctionAggregateFilteredQueryDefinition.DataSource,
            filterQuery: Datadog.MonitorFormulaAndFunctionAggregateFilterQuery,
            filters: [Datadog.MonitorFormulaAndFunctionAggregateQueryFilter],
            compute: [Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute]?,
            groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy]?,
            name: String?
        ) {
            self.baseQuery = baseQuery
            self.dataSource = dataSource
            self.filterQuery = filterQuery
            self.filters = filters
            self.compute = compute
            self.groupBy = groupBy
            self.name = name
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionAggregateFilteredQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.MonitorFormulaAndFunctionAggregateFilteredQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregateFilteredQuery = "aggregate_filtered_query"
    }
}
