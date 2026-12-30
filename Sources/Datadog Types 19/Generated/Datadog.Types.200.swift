public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleDataRelationships: Hashable, Sendable, JSON.Coded {
        public var layers: Datadog.ScheduleDataRelationshipsLayers?
        public var teams: Datadog.DataRelationshipsTeams?

        public init(layers: Datadog.ScheduleDataRelationshipsLayers? = nil, teams: Datadog.DataRelationshipsTeams? = nil) {
            self.layers = layers
            self.teams = teams
        }
    }
}
