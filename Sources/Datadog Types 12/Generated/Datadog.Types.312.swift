public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionReferenceTableQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.MonitorFormulaAndFunctionReferenceTableQueryDefinition.DataSource
        public var tableName: String
        public var columns: [Datadog.MonitorFormulaAndFunctionReferenceTableColumn]?
        public var name: String?
        public var queryFilter: String?

        public init(tableName: String, columns: [Datadog.MonitorFormulaAndFunctionReferenceTableColumn]? = nil, name: String? = nil, queryFilter: String? = nil) {
            self.tableName = tableName
            self.columns = columns
            self.name = name
            self.queryFilter = queryFilter
            self.dataSource = .referenceTable
        }

        private init(
            dataSource: Datadog.MonitorFormulaAndFunctionReferenceTableQueryDefinition.DataSource,
            tableName: String,
            columns: [Datadog.MonitorFormulaAndFunctionReferenceTableColumn]?,
            name: String?,
            queryFilter: String?
        ) {
            self.dataSource = dataSource
            self.tableName = tableName
            self.columns = columns
            self.name = name
            self.queryFilter = queryFilter
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionReferenceTableQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.MonitorFormulaAndFunctionReferenceTableQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case referenceTable = "reference_table"
    }
}
