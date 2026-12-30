public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringEntraIdAzureAppRegistrationsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .entraIdAzureAppRegistrations
        }

        private init(attributes: Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsAttributes, id: String, type: Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringEntraIdAzureAppRegistrationsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entraIdAzureAppRegistrations = "entra_id_azure_app_registrations"
    }
}
