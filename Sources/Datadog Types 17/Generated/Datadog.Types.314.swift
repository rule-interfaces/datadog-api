import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentPostmortemUpdatedTrigger: Hashable, Sendable, JSON.Coded {
        @Named("executionLimit")
        public var executionLimit: Datadog.ExecutionLimit?
        @Named("incidentType")
        public var incidentType: String?
        @Named("tagCondition")
        public var tagCondition: Datadog.IncidentCondition?

        public init(executionLimit: Datadog.ExecutionLimit? = nil, incidentType: String? = nil, tagCondition: Datadog.IncidentCondition? = nil) {
            self.executionLimit = executionLimit
            self.incidentType = incidentType
            self.tagCondition = tagCondition
        }
    }
}
