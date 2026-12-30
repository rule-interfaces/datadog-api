public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRelationships: Hashable, Sendable, JSON.Coded {
        public var teamLinks: Datadog.RelationshipToTeamLinks?
        public var userTeamPermissions: Datadog.RelationshipToUserTeamPermission?

        public init(teamLinks: Datadog.RelationshipToTeamLinks? = nil, userTeamPermissions: Datadog.RelationshipToUserTeamPermission? = nil) {
            self.teamLinks = teamLinks
            self.userTeamPermissions = userTeamPermissions
        }
    }
}
