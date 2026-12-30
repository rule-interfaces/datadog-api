import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSavedTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentSavedTrigger")
        public var incidentSavedTrigger: Datadog.IncidentSavedTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentSavedTrigger: Datadog.IncidentSavedTrigger, startStepNames: [String]? = nil) {
            self.incidentSavedTrigger = incidentSavedTrigger
            self.startStepNames = startStepNames
        }
    }
}
