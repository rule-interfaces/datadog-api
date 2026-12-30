public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationCredentialsValidateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringIntegrationCredentialsValidateAttributes
        public let type: Datadog.SecurityMonitoringIntegrationCredentialsValidateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringIntegrationCredentialsValidateAttributes) {
            self.attributes = attributes
            self.type = .integrationConfig
        }

        private init(attributes: Datadog.SecurityMonitoringIntegrationCredentialsValidateAttributes, type: Datadog.SecurityMonitoringIntegrationCredentialsValidateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationCredentialsValidateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringIntegrationCredentialsValidateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConfig = "integration_config"
    }
}
