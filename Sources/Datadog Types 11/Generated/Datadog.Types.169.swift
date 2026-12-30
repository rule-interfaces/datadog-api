public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandleRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentHandleRelationshipData

        public init(data: Datadog.IncidentHandleRelationshipData) {
            self.data = data
        }
    }
}
