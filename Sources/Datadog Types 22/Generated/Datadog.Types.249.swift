public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinkRelationships: Hashable, Sendable, JSON.Coded {
        public var parentTeam: Datadog.TeamHierarchyLinkTeamRelationship
        public var subTeam: Datadog.TeamHierarchyLinkTeamRelationship

        public init(parentTeam: Datadog.TeamHierarchyLinkTeamRelationship, subTeam: Datadog.TeamHierarchyLinkTeamRelationship) {
            self.parentTeam = parentTeam
            self.subTeam = subTeam
        }
    }
}
