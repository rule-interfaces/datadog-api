public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUpdateRelationships: Hashable, Sendable, JSON.Coded {
        public var teamLinks: Datadog.RelationshipToTeamLinks?

        public init(teamLinks: Datadog.RelationshipToTeamLinks? = nil) {
            self.teamLinks = teamLinks
        }
    }
}
