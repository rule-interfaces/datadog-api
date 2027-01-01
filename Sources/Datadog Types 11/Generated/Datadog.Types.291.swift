import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCondition: Hashable, Sendable, JSON.Coded {
        @Named("tagValues")
        public var tagValues: [Datadog.IncidentTagValue]?

        public init(tagValues: [Datadog.IncidentTagValue]? = nil) {
            self.tagValues = tagValues
        }
    }
}
