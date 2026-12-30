public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserResponseRelationships: Hashable, Sendable, JSON.Coded {
        public var org: Datadog.RelationshipToOrganization?
        public var otherOrgs: Datadog.RelationshipToOrganizations?
        public var otherUsers: Datadog.RelationshipToUsers?
        public var roles: Datadog.RelationshipToRoles?

        public init(
            org: Datadog.RelationshipToOrganization? = nil,
            otherOrgs: Datadog.RelationshipToOrganizations? = nil,
            otherUsers: Datadog.RelationshipToUsers? = nil,
            roles: Datadog.RelationshipToRoles? = nil
        ) {
            self.org = org
            self.otherOrgs = otherOrgs
            self.otherUsers = otherUsers
            self.roles = roles
        }
    }
}
