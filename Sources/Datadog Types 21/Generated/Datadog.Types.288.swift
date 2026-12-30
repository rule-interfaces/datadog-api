import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponderCreatedTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentResponderCreatedTrigger")
        public var incidentResponderCreatedTrigger: Datadog.IncidentResponderCreatedTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentResponderCreatedTrigger: Datadog.IncidentResponderCreatedTrigger, startStepNames: [String]? = nil) {
            self.incidentResponderCreatedTrigger = incidentResponderCreatedTrigger
            self.startStepNames = startStepNames
        }
    }
}
