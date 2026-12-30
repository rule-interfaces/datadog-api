public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMemberRelationships: Hashable, Sendable, JSON.Coded {
        public var team: Datadog.TeamHierarchyMemberTeamRelationship
        public var user: Datadog.TeamHierarchyMemberUserRelationship

        public init(team: Datadog.TeamHierarchyMemberTeamRelationship, user: Datadog.TeamHierarchyMemberUserRelationship) {
            self.team = team
            self.user = user
        }
    }
}
