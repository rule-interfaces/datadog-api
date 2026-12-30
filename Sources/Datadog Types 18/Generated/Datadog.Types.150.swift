public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRelationships: Hashable, Sendable, JSON.Coded {
        public var memberTeam: Datadog.RelationshipToTeamLinks?
        public var memberUser: Datadog.UsersRelationship?

        public init(memberTeam: Datadog.RelationshipToTeamLinks? = nil, memberUser: Datadog.UsersRelationship? = nil) {
            self.memberTeam = memberTeam
            self.memberUser = memberUser
        }
    }
}
