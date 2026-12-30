public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringBatchMigrationData]
        public var meta: Datadog.SecurityMonitoringBatchMigrationListMeta

        public init(data: [Datadog.SecurityMonitoringBatchMigrationData], meta: Datadog.SecurityMonitoringBatchMigrationListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
