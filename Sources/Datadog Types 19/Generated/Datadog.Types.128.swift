public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleCreateRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var teams: Datadog.DataRelationshipsTeams?

        public init(teams: Datadog.DataRelationshipsTeams? = nil) {
            self.teams = teams
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleUpdateRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var teams: Datadog.DataRelationshipsTeams?

        public init(teams: Datadog.DataRelationshipsTeams? = nil) {
            self.teams = teams
        }
    }
}
