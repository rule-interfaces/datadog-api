public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageScheduledActionRelationships: Hashable, Sendable, JSON.Coded {
        public var schedules: Datadog.OnCallPageScheduledActionRelationshipsSchedules?
        public var users: Datadog.OnCallPageScheduledActionRelationshipsUsers?

        public init(schedules: Datadog.OnCallPageScheduledActionRelationshipsSchedules? = nil, users: Datadog.OnCallPageScheduledActionRelationshipsUsers? = nil) {
            self.schedules = schedules
            self.users = users
        }
    }
}
