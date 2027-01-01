public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigSentinelOneSecrets: Hashable, Sendable, JSON.Coded {
        public var apiToken: String

        public init(apiToken: String) {
            self.apiToken = apiToken
        }
    }
}
