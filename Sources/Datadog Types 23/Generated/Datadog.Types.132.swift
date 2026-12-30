public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringIntegrationConfigCreateAttributes
        public let type: Datadog.SecurityMonitoringIntegrationConfigCreateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringIntegrationConfigCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationConfig
        }

        private init(attributes: Datadog.SecurityMonitoringIntegrationConfigCreateAttributes, type: Datadog.SecurityMonitoringIntegrationConfigCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringIntegrationConfigCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConfig = "integration_config"
    }
}
