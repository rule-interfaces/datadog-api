import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentPostmortemUpdatedTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentPostmortemUpdatedTrigger")
        public var incidentPostmortemUpdatedTrigger: Datadog.IncidentPostmortemUpdatedTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentPostmortemUpdatedTrigger: Datadog.IncidentPostmortemUpdatedTrigger, startStepNames: [String]? = nil) {
            self.incidentPostmortemUpdatedTrigger = incidentPostmortemUpdatedTrigger
            self.startStepNames = startStepNames
        }
    }
}
