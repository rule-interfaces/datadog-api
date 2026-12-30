public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringBatchMigrationData

        public init(data: Datadog.SecurityMonitoringBatchMigrationData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCriticalAssetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringCriticalAsset]?

        public init(data: [Datadog.SecurityMonitoringCriticalAsset]? = nil) {
            self.data = data
        }
    }
}
