public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringSignal?

        public init(data: Datadog.SecurityMonitoringSignal? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringTerraformExportResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringTerraformExportData?

        public init(data: Datadog.SecurityMonitoringTerraformExportData? = nil) {
            self.data = data
        }
    }
}
