public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinkCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var parentTeam: Datadog.TeamHierarchyLinkCreateTeamRelationship
        public var subTeam: Datadog.TeamHierarchyLinkCreateTeamRelationship

        public init(parentTeam: Datadog.TeamHierarchyLinkCreateTeamRelationship, subTeam: Datadog.TeamHierarchyLinkCreateTeamRelationship) {
            self.parentTeam = parentTeam
            self.subTeam = subTeam
        }
    }
}
