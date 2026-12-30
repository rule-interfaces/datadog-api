public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringOktaIntegrationCredentialsValidateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringOktaIntegrationCredentialsValidateAttributes.IntegrationType
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets

        public init(domain: String, secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets) {
            self.domain = domain
            self.secrets = secrets
            self.integrationType = .okta
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringOktaIntegrationCredentialsValidateAttributes.IntegrationType,
            secrets: Datadog.SecurityMonitoringIntegrationConfigOktaSecrets
        ) {
            self.domain = domain
            self.integrationType = integrationType
            self.secrets = secrets
        }
    }
}

extension Datadog.SecurityMonitoringOktaIntegrationCredentialsValidateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringOktaIntegrationCredentialsValidateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta = "OKTA"
    }
}
