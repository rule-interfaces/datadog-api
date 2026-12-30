public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRoleAssignmentRelationshipsResponse: Hashable, Sendable, JSON.Coded {
        public var responder: Datadog.IncidentRoleAssignmentResponderRelationship
        public var createdByUser: Datadog.IncidentRoleAssignmentResponderRelationship?
        public var lastModifiedByUser: Datadog.IncidentRoleAssignmentResponderRelationship?
        public var reservedRole: Datadog.IncidentRoleAssignmentRoleRelationship?
        public var userDefinedRole: Datadog.IncidentRoleAssignmentRoleRelationship?

        public init(
            responder: Datadog.IncidentRoleAssignmentResponderRelationship,
            createdByUser: Datadog.IncidentRoleAssignmentResponderRelationship? = nil,
            lastModifiedByUser: Datadog.IncidentRoleAssignmentResponderRelationship? = nil,
            reservedRole: Datadog.IncidentRoleAssignmentRoleRelationship? = nil,
            userDefinedRole: Datadog.IncidentRoleAssignmentRoleRelationship? = nil
        ) {
            self.responder = responder
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
            self.reservedRole = reservedRole
            self.userDefinedRole = userDefinedRole
        }
    }
}
