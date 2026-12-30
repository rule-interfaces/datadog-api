public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetDefinition: Hashable, Sendable, JSON.Coded {
        public var dataSource: String
        public var name: String
        public var columns: [Datadog.SecurityMonitoringDatasetColumn]?
        public var indexes: [String]?
        public var queryFilter: String?
        public var search: Datadog.SecurityMonitoringDatasetSearch?
        public var storage: String?
        public var tableName: String?
        public var timeWindow: Datadog.SecurityMonitoringDatasetTimeWindow?

        public init(
            dataSource: String,
            name: String,
            columns: [Datadog.SecurityMonitoringDatasetColumn]? = nil,
            indexes: [String]? = nil,
            queryFilter: String? = nil,
            search: Datadog.SecurityMonitoringDatasetSearch? = nil,
            storage: String? = nil,
            tableName: String? = nil,
            timeWindow: Datadog.SecurityMonitoringDatasetTimeWindow? = nil
        ) {
            self.dataSource = dataSource
            self.name = name
            self.columns = columns
            self.indexes = indexes
            self.queryFilter = queryFilter
            self.search = search
            self.storage = storage
            self.tableName = tableName
            self.timeWindow = timeWindow
        }
    }
}
