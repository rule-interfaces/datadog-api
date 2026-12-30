public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageScheduledActionRelationshipsUsers: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OnCallPageUserRelationshipData]?

        public init(data: [Datadog.OnCallPageUserRelationshipData]? = nil) {
            self.data = data
        }
    }
}
