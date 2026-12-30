import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentScheduleTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentScheduleTrigger")
        public var incidentScheduleTrigger: Datadog.IncidentScheduleTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentScheduleTrigger: Datadog.IncidentScheduleTrigger, startStepNames: [String]? = nil) {
            self.incidentScheduleTrigger = incidentScheduleTrigger
            self.startStepNames = startStepNames
        }
    }
}
