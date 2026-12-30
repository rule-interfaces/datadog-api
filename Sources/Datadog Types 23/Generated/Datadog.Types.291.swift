public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var augmentQuery: Datadog.MonitorFormulaAndFunctionAggregateAugmentQuery
        public var baseQuery: Datadog.MonitorFormulaAndFunctionAggregateBaseQuery
        public var compute: [Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute]
        public let dataSource: Datadog.MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition.DataSource
        public var groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy]
        public var joinCondition: Datadog.MonitorFormulaAndFunctionAggregateQueryJoinCondition
        public var name: String?

        public init(
            augmentQuery: Datadog.MonitorFormulaAndFunctionAggregateAugmentQuery,
            baseQuery: Datadog.MonitorFormulaAndFunctionAggregateBaseQuery,
            compute: [Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute],
            groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy],
            joinCondition: Datadog.MonitorFormulaAndFunctionAggregateQueryJoinCondition,
            name: String? = nil
        ) {
            self.augmentQuery = augmentQuery
            self.baseQuery = baseQuery
            self.compute = compute
            self.groupBy = groupBy
            self.joinCondition = joinCondition
            self.name = name
            self.dataSource = .aggregateAugmentedQuery
        }

        private init(
            augmentQuery: Datadog.MonitorFormulaAndFunctionAggregateAugmentQuery,
            baseQuery: Datadog.MonitorFormulaAndFunctionAggregateBaseQuery,
            compute: [Datadog.MonitorFormulaAndFunctionEventQueryDefinitionCompute],
            dataSource: Datadog.MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition.DataSource,
            groupBy: [Datadog.MonitorFormulaAndFunctionEventQueryGroupBy],
            joinCondition: Datadog.MonitorFormulaAndFunctionAggregateQueryJoinCondition,
            name: String?
        ) {
            self.augmentQuery = augmentQuery
            self.baseQuery = baseQuery
            self.compute = compute
            self.dataSource = dataSource
            self.groupBy = groupBy
            self.joinCondition = joinCondition
            self.name = name
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregateAugmentedQuery = "aggregate_augmented_query"
    }
}
