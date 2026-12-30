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
    public struct IncidentRoleAssignmentDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentRoleAssignmentDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentRoleAssignmentDataResponse.TypeValue
        public var relationships: Datadog.IncidentRoleAssignmentRelationshipsResponse?

        public init(
            attributes: Datadog.IncidentRoleAssignmentDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.IncidentRoleAssignmentRelationshipsResponse? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentRoleAssignments
        }

        private init(
            attributes: Datadog.IncidentRoleAssignmentDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentRoleAssignmentDataResponse.TypeValue,
            relationships: Datadog.IncidentRoleAssignmentRelationshipsResponse?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentRoleAssignmentDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentRoleAssignmentDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentRoleAssignments = "incident_role_assignments"
    }
}
