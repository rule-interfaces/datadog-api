import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactUpdatedTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentImpactUpdatedTrigger")
        public var incidentImpactUpdatedTrigger: Datadog.IncidentImpactUpdatedTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentImpactUpdatedTrigger: Datadog.IncidentImpactUpdatedTrigger, startStepNames: [String]? = nil) {
            self.incidentImpactUpdatedTrigger = incidentImpactUpdatedTrigger
            self.startStepNames = startStepNames
        }
    }
}
