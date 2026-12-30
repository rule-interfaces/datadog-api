public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationKeyEntities: Hashable, Sendable, JSON.Coded {
        public var actors: [Datadog.SecurityAgentInvestigationEntity]
        public var targets: [Datadog.SecurityAgentInvestigationEntity]

        public init(actors: [Datadog.SecurityAgentInvestigationEntity], targets: [Datadog.SecurityAgentInvestigationEntity]) {
            self.actors = actors
            self.targets = targets
        }
    }
}
