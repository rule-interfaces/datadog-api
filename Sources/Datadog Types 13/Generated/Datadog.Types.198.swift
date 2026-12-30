public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageServiceNowIncidentRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OnCallPageServiceNowIncidentRelationshipData?

        public init(data: Datadog.OnCallPageServiceNowIncidentRelationshipData? = nil) {
            self.data = data
        }
    }
}
