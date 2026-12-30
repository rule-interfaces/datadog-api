public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringIntegrationConfigAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringIntegrationConfigData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringIntegrationConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationConfig
        }

        private init(attributes: Datadog.SecurityMonitoringIntegrationConfigAttributes, id: String, type: Datadog.SecurityMonitoringIntegrationConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringIntegrationConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConfig = "integration_config"
    }
}
