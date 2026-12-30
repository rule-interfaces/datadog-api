public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationProcessLineage: Hashable, Sendable, JSON.Coded {
        public var processes: [Datadog.SecurityAgentInvestigationLineageProcess]
        public var entities: [Datadog.SecurityAgentInvestigationStepEntity]?

        public init(processes: [Datadog.SecurityAgentInvestigationLineageProcess], entities: [Datadog.SecurityAgentInvestigationStepEntity]? = nil) {
            self.processes = processes
            self.entities = entities
        }
    }
}
