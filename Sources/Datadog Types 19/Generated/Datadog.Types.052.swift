public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringIntegrationConfigData]

        public init(data: [Datadog.SecurityMonitoringIntegrationConfigData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringIntegrationConfigData

        public init(data: Datadog.SecurityMonitoringIntegrationConfigData) {
            self.data = data
        }
    }
}
