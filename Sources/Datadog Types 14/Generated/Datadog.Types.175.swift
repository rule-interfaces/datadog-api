public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringOktaIntegrationConfigCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringOktaIntegrationConfigCreateAttributes.IntegrationType
        public var name: String
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets
        public var settings: JSON?

        public init(domain: String, name: String, secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets, settings: JSON? = nil) {
            self.domain = domain
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .okta
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringOktaIntegrationConfigCreateAttributes.IntegrationType,
            name: String,
            secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets,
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

extension Datadog.SecurityMonitoringOktaIntegrationConfigCreateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringOktaIntegrationConfigCreateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta = "OKTA"
    }
}
