public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigGoogleWorkspaceSecrets: Hashable, Sendable, JSON.Coded {
        public var serviceAccountJson: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceServiceAccount
        public var adminEmail: String?

        public init(serviceAccountJson: Datadog.SecurityMonitoringIntegrationConfigGoogleWorkspaceServiceAccount, adminEmail: String? = nil) {
            self.serviceAccountJson = serviceAccountJson
            self.adminEmail = adminEmail
        }
    }
}
