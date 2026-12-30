public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataQualityEntityMetricConfig: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: String
        public var customSql: String?
        public var customWhere: String?
        public var groupByColumns: [String]?

        public init(entityId: String, entityType: String, customSql: String? = nil, customWhere: String? = nil, groupByColumns: [String]? = nil) {
            self.entityId = entityId
            self.entityType = entityType
            self.customSql = customSql
            self.customWhere = customWhere
            self.groupByColumns = groupByColumns
        }
    }
}
