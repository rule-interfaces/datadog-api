public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageScheduledActionRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OnCallPageScheduledActionRelationshipData?

        public init(data: Datadog.OnCallPageScheduledActionRelationshipData? = nil) {
            self.data = data
        }
    }
}
