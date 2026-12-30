public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamRelationships: Hashable, Sendable, JSON.Coded {
        public var team: Datadog.RelationshipToUserTeamTeam?
        public var user: Datadog.RelationshipToUserTeamUser?

        public init(team: Datadog.RelationshipToUserTeamTeam? = nil, user: Datadog.RelationshipToUserTeamUser? = nil) {
            self.team = team
            self.user = user
        }
    }
}
