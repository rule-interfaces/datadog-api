public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRoleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentUserDefinedRoleDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentUserDefinedRoleDataResponse.TypeValue
        public var relationships: Datadog.IncidentUserDefinedRoleRelationshipsResponse?

        public init(
            attributes: Datadog.IncidentUserDefinedRoleDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.IncidentUserDefinedRoleRelationshipsResponse? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentUserDefinedRoles
        }

        private init(
            attributes: Datadog.IncidentUserDefinedRoleDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentUserDefinedRoleDataResponse.TypeValue,
            relationships: Datadog.IncidentUserDefinedRoleRelationshipsResponse?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentUserDefinedRoleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUserDefinedRoleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentUserDefinedRoles = "incident_user_defined_roles"
    }
}
