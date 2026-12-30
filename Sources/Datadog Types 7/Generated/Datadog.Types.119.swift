public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes.IntegrationType

        public init(domain: String) {
            self.domain = domain
            self.integrationType = .entraId
        }

        private init(domain: String, integrationType: Datadog.SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes.IntegrationType) {
            self.domain = domain
            self.integrationType = integrationType
        }
    }
}

extension Datadog.SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entraId = "ENTRA_ID"
    }
}
