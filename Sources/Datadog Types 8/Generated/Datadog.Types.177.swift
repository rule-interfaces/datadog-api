public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipRuleTeamMapping: Hashable, Sendable, JSON.Coded {
        public var mappingId: String
        public var teamHandle: String

        public init(mappingId: String, teamHandle: String) {
            self.mappingId = mappingId
            self.teamHandle = teamHandle
        }
    }
}
