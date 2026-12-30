public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringIntegrationConfigUpdateAttributes
        public let type: Datadog.SecurityMonitoringIntegrationConfigUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringIntegrationConfigUpdateAttributes) {
            self.attributes = attributes
            self.type = .integrationConfig
        }

        private init(attributes: Datadog.SecurityMonitoringIntegrationConfigUpdateAttributes, type: Datadog.SecurityMonitoringIntegrationConfigUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringIntegrationConfigUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConfig = "integration_config"
    }
}
