public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes.IntegrationType
        public var name: String
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets
        public var settings: JSON?

        public init(domain: String, name: String, secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets, settings: JSON? = nil) {
            self.domain = domain
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .sentinelone
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes.IntegrationType,
            name: String,
            secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets,
            settings: JSON?
        ) {
            self.domain = domain
            self.integrationType = integrationType
            self.name = name
            self.secrets = secrets
            self.settings = settings
        }
    }
}

extension Datadog.SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sentinelone = "SENTINELONE"
    }
}
