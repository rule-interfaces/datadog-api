public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponderRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.RelationshipToUser?
        public var lastModifiedBy: Datadog.RelationshipToUser?
        public var roleAssignments: Datadog.IncidentResponderRoleAssignmentsRelationship?
        public var user: Datadog.NullableRelationshipToUser?

        public init(
            createdBy: Datadog.RelationshipToUser? = nil,
            lastModifiedBy: Datadog.RelationshipToUser? = nil,
            roleAssignments: Datadog.IncidentResponderRoleAssignmentsRelationship? = nil,
            user: Datadog.NullableRelationshipToUser? = nil
        ) {
            self.createdBy = createdBy
            self.lastModifiedBy = lastModifiedBy
            self.roleAssignments = roleAssignments
            self.user = user
        }
    }
}
