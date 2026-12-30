public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public let integrationType: Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes.IntegrationType
        public var domain: String?
        public var enabled: Bool?
        public var name: String?
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets?
        public var settings: JSON?

        public init(domain: String? = nil, enabled: Bool? = nil, name: String? = nil, secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets? = nil, settings: JSON? = nil) {
            self.domain = domain
            self.enabled = enabled
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .googleWorkspace
        }

        private init(
            integrationType: Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes.IntegrationType,
            domain: String?,
            enabled: Bool?,
            name: String?,
            secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets?,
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

extension Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleWorkspace = "GOOGLE_WORKSPACE"
    }
}
