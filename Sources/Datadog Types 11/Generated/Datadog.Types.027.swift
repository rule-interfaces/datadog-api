public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentConfigurationDataRequest: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.IncidentConfigurationDataRequest.TypeValue
        public var attributes: Datadog.IncidentConfigurationDataAttributesRequest?

        public init(attributes: Datadog.IncidentConfigurationDataAttributesRequest? = nil) {
            self.attributes = attributes
            self.type = .incidentsConfigurations
        }

        private init(type: Datadog.IncidentConfigurationDataRequest.TypeValue, attributes: Datadog.IncidentConfigurationDataAttributesRequest?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentConfigurationDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentConfigurationDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsConfigurations = "incidents_configurations"
    }
}
