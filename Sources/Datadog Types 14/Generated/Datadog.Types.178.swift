public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringOktaIntegrationConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public let integrationType: Datadog.SecurityMonitoringOktaIntegrationConfigUpdateAttributes.IntegrationType
        public var domain: String?
        public var enabled: Bool?
        public var name: String?
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets?
        public var settings: JSON?

        public init(domain: String? = nil, enabled: Bool? = nil, name: String? = nil, secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets? = nil, settings: JSON? = nil) {
            self.domain = domain
            self.enabled = enabled
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .okta
        }

        private init(
            integrationType: Datadog.SecurityMonitoringOktaIntegrationConfigUpdateAttributes.IntegrationType,
            domain: String?,
            enabled: Bool?,
            name: String?,
            secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets?,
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

extension Datadog.SecurityMonitoringOktaIntegrationConfigUpdateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringOktaIntegrationConfigUpdateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta = "OKTA"
    }
}
