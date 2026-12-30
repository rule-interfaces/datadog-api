public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourcesListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringBatchMigrationResourceData]
        public var meta: Datadog.SecurityMonitoringBatchMigrationListMeta

        public init(data: [Datadog.SecurityMonitoringBatchMigrationResourceData], meta: Datadog.SecurityMonitoringBatchMigrationListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
