public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes.IntegrationType
        public var name: String
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets
        public var settings: JSON?

        public init(domain: String, name: String, secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets, settings: JSON? = nil) {
            self.domain = domain
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .crowdstrike
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes.IntegrationType,
            name: String,
            secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets,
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

extension Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crowdstrike = "CROWDSTRIKE"
    }
}
