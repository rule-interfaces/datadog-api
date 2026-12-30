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
    public struct IncidentResponderDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentResponderDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentResponderDataResponse.TypeValue
        public var relationships: Datadog.IncidentResponderRelationships?

        public init(attributes: Datadog.IncidentResponderDataAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.IncidentResponderRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentResponders
        }

        private init(
            attributes: Datadog.IncidentResponderDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentResponderDataResponse.TypeValue,
            relationships: Datadog.IncidentResponderRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentResponderDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentResponderDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentResponders = "incident_responders"
    }
}
