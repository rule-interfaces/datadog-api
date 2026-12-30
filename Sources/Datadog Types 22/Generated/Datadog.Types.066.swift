public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCriticalAssetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringCriticalAsset?

        public init(data: Datadog.SecurityMonitoringCriticalAsset? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringAWSIdentityCenterAWSAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsData

        public init(data: Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsData) {
            self.data = data
        }
    }
}
