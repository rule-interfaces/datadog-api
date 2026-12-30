public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourcesCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var resources: [Datadog.SecurityMonitoringBatchMigrationResourceCreateItem]

        public init(resources: [Datadog.SecurityMonitoringBatchMigrationResourceCreateItem]) {
            self.resources = resources
        }
    }
}
