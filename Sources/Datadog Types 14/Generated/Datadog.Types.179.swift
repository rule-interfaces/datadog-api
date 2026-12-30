public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public let integrationType: Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes.IntegrationType
        public var domain: String?
        public var enabled: Bool?
        public var name: String?
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets?
        public var settings: JSON?

        public init(domain: String? = nil, enabled: Bool? = nil, name: String? = nil, secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets? = nil, settings: JSON? = nil) {
            self.domain = domain
            self.enabled = enabled
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .crowdstrike
        }

        private init(
            integrationType: Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes.IntegrationType,
            domain: String?,
            enabled: Bool?,
            name: String?,
            secrets: Datadog.SecurityMonitoringIntegrationConfigCrowdStrikeSecrets?,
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

extension Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crowdstrike = "CROWDSTRIKE"
    }
}
