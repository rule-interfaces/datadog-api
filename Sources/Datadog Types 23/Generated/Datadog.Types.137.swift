public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringDatasetData

        public init(data: Datadog.SecurityMonitoringDatasetData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringDatasetData]
        public var meta: Datadog.SecurityMonitoringDatasetsListMeta

        public init(data: [Datadog.SecurityMonitoringDatasetData], meta: Datadog.SecurityMonitoringDatasetsListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
