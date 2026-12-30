public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes.IntegrationType
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets

        public init(domain: String, secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets) {
            self.domain = domain
            self.secrets = secrets
            self.integrationType = .sentinelone
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes.IntegrationType,
            secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets
        ) {
            self.domain = domain
            self.integrationType = integrationType
            self.secrets = secrets
        }
    }
}

extension Datadog.SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sentinelone = "SENTINELONE"
    }
}
