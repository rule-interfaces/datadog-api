import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactCreatedTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("incidentImpactCreatedTrigger")
        public var incidentImpactCreatedTrigger: Datadog.IncidentImpactCreatedTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(incidentImpactCreatedTrigger: Datadog.IncidentImpactCreatedTrigger, startStepNames: [String]? = nil) {
            self.incidentImpactCreatedTrigger = incidentImpactCreatedTrigger
            self.startStepNames = startStepNames
        }
    }
}
