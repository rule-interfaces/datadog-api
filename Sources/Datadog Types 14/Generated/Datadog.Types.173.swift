public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes.IntegrationType
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets

        public init(domain: String, secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets) {
            self.domain = domain
            self.secrets = secrets
            self.integrationType = .crowdstrike
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes.IntegrationType,
            secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets
        ) {
            self.domain = domain
            self.integrationType = integrationType
            self.secrets = secrets
        }
    }
}

extension Datadog.SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crowdstrike = "CROWDSTRIKE"
    }
}
