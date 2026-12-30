public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyDataRelationships: Hashable, Sendable, JSON.Coded {
        public var steps: Datadog.EscalationPolicyDataRelationshipsSteps
        public var teams: Datadog.DataRelationshipsTeams?

        public init(steps: Datadog.EscalationPolicyDataRelationshipsSteps, teams: Datadog.DataRelationshipsTeams? = nil) {
            self.steps = steps
            self.teams = teams
        }
    }
}
