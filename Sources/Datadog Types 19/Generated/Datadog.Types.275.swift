public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinkTeamRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamHierarchyLinkTeam

        public init(data: Datadog.TeamHierarchyLinkTeam) {
            self.data = data
        }
    }
}
