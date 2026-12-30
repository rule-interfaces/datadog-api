import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCreatedTrigger: Hashable, Sendable, JSON.Coded {
        @Named("incidentType")
        public var incidentType: String?
        @Named("tagCondition")
        public var tagCondition: Datadog.IncidentCondition?

        public init(incidentType: String? = nil, tagCondition: Datadog.IncidentCondition? = nil) {
            self.incidentType = incidentType
            self.tagCondition = tagCondition
        }
    }
}
