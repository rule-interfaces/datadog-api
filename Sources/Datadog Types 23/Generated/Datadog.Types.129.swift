public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourcesCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringBatchMigrationResourceData]

        public init(data: [Datadog.SecurityMonitoringBatchMigrationResourceData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationResourceData

        public init(data: Datadog.SecurityMonitoringBatchMigrationResourceData) {
            self.data = data
        }
    }
}
