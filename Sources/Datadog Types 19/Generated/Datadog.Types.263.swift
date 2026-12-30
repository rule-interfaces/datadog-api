public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleMemberRelationships: Hashable, Sendable, JSON.Coded {
        public var user: Datadog.ScheduleMemberRelationshipsUser?

        public init(user: Datadog.ScheduleMemberRelationshipsUser? = nil) {
            self.user = user
        }
    }
}
