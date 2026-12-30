import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCreatedTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentCreatedTrigger")
        public var incidentCreatedTrigger: Datadog.IncidentCreatedTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentCreatedTrigger: Datadog.IncidentCreatedTrigger, startStepNames: [String]? = nil) {
            self.incidentCreatedTrigger = incidentCreatedTrigger
            self.startStepNames = startStepNames
        }
    }
}
