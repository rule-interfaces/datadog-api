public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRoleDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentUserDefinedRoleDataAttributesRequest
        public var relationships: Datadog.IncidentUserDefinedRoleRelationshipsRequest
        public let type: Datadog.IncidentUserDefinedRoleDataRequest.TypeValue

        public init(attributes: Datadog.IncidentUserDefinedRoleDataAttributesRequest, relationships: Datadog.IncidentUserDefinedRoleRelationshipsRequest) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentUserDefinedRoles
        }

        private init(
            attributes: Datadog.IncidentUserDefinedRoleDataAttributesRequest,
            relationships: Datadog.IncidentUserDefinedRoleRelationshipsRequest,
            type: Datadog.IncidentUserDefinedRoleDataRequest.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentUserDefinedRoleDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUserDefinedRoleDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentUserDefinedRoles = "incident_user_defined_roles"
    }
}
