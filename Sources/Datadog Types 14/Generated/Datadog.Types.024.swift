import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationActivateData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SecurityMonitoringIntegrationActivateData.TypeValue.activateEntraIdRequest)
        public let type: Datadog.SecurityMonitoringIntegrationActivateData.TypeValue
        public var attributes: Datadog.SecurityMonitoringIntegrationActivateAttributes?

        public init(attributes: Datadog.SecurityMonitoringIntegrationActivateAttributes? = nil) {
            self.attributes = attributes
            self.type = .activateEntraIdRequest
        }

        private init(type: Datadog.SecurityMonitoringIntegrationActivateData.TypeValue, attributes: Datadog.SecurityMonitoringIntegrationActivateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationActivateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringIntegrationActivateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case activateEntraIdRequest = "activate_entra_id_request"
    }
}
