public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes.IntegrationType
        public var secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets

        public init(domain: String, secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets) {
            self.domain = domain
            self.secrets = secrets
            self.integrationType = .googleWorkspace
        }

        private init(
            domain: String,
            integrationType: Datadog.SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes.IntegrationType,
            secrets: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets
        ) {
            self.domain = domain
            self.integrationType = integrationType
            self.secrets = secrets
        }
    }
}

extension Datadog.SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleWorkspace = "GOOGLE_WORKSPACE"
    }
}
