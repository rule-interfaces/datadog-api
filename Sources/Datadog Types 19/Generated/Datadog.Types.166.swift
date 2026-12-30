public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamConnectionRelationships: Hashable, Sendable, JSON.Coded {
        public var connectedTeam: Datadog.ConnectedTeamRef?
        public var team: Datadog.TeamRef?

        public init(connectedTeam: Datadog.ConnectedTeamRef? = nil, team: Datadog.TeamRef? = nil) {
            self.connectedTeam = connectedTeam
            self.team = team
        }
    }
}
