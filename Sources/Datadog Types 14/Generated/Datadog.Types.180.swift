public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public let integrationType: Datadog.SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes.IntegrationType
        public var domain: String?
        public var enabled: Bool?
        public var name: String?
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets?
        public var settings: JSON?

        public init(domain: String? = nil, enabled: Bool? = nil, name: String? = nil, secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets? = nil, settings: JSON? = nil) {
            self.domain = domain
            self.enabled = enabled
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .sentinelone
        }

        private init(
            integrationType: Datadog.SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes.IntegrationType,
            domain: String?,
            enabled: Bool?,
            name: String?,
            secrets: Datadog.SecurityMonitoringIntegrationConfigSentinelOneSecrets?,
            settings: JSON?
        ) {
            self.integrationType = integrationType
            self.domain = domain
            self.enabled = enabled
            self.name = name
            self.secrets = secrets
            self.settings = settings
        }
    }
}

extension Datadog.SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sentinelone = "SENTINELONE"
    }
}
