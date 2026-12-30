import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentTrigger")
        public var incidentTrigger: Datadog.IncidentTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentTrigger: Datadog.IncidentTrigger, startStepNames: [String]? = nil) {
            self.incidentTrigger = incidentTrigger
            self.startStepNames = startStepNames
        }
    }
}
