public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentConfigurationDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentConfigurationDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentConfigurationDataResponse.TypeValue
        public var relationships: Datadog.IncidentConfigurationRelationships?

        public init(attributes: Datadog.IncidentConfigurationDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.IncidentConfigurationRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentsConfigurations
        }

        private init(
            attributes: Datadog.IncidentConfigurationDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentConfigurationDataResponse.TypeValue,
            relationships: Datadog.IncidentConfigurationRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentConfigurationDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentConfigurationDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsConfigurations = "incidents_configurations"
    }
}
