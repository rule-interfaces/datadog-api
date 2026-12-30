public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes.IntegrationType
        public var name: String
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets
        public var settings: JSON?

        public init(domain: String, name: String, secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets, settings: JSON? = nil) {
            self.domain = domain
            self.name = name
            self.secrets = secrets
            self.settings = settings
            self.integrationType = .googleWorkspace
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes.IntegrationType,
            name: String,
            secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets,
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

extension Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleWorkspace = "GOOGLE_WORKSPACE"
    }
}
