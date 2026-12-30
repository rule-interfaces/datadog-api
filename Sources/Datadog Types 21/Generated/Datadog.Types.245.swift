public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataQualityQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.MonitorFormulaAndFunctionDataQualityQueryDefinition.DataSource
        public var filter: String
        public var measure: String
        public var name: String
        public var groupBy: [String]?
        public var monitorOptions: Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions?
        public var runFilter: String?
        public var schemaVersion: String?
        public var scope: String?

        public init(
            filter: String,
            measure: String,
            name: String,
            groupBy: [String]? = nil,
            monitorOptions: Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions? = nil,
            runFilter: String? = nil,
            schemaVersion: String? = nil,
            scope: String? = nil
        ) {
            self.filter = filter
            self.measure = measure
            self.name = name
            self.groupBy = groupBy
            self.monitorOptions = monitorOptions
            self.runFilter = runFilter
            self.schemaVersion = schemaVersion
            self.scope = scope
            self.dataSource = .dataQualityMetrics
        }

        private init(
            dataSource: Datadog.MonitorFormulaAndFunctionDataQualityQueryDefinition.DataSource,
            filter: String,
            measure: String,
            name: String,
            groupBy: [String]?,
            monitorOptions: Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions?,
            runFilter: String?,
            schemaVersion: String?,
            scope: String?
        ) {
            self.dataSource = dataSource
            self.filter = filter
            self.measure = measure
            self.name = name
            self.groupBy = groupBy
            self.monitorOptions = monitorOptions
            self.runFilter = runFilter
            self.schemaVersion = schemaVersion
            self.scope = scope
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataQualityMetrics = "data_quality_metrics"
    }
}
