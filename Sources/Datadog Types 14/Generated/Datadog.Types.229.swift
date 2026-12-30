public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleRequestDataAttributesLayersItemsMembersItems: Hashable, Sendable, JSON.Coded {
        public var user: Datadog.ScheduleRequestDataAttributesLayersItemsMembersItemsUser?

        public init(user: Datadog.ScheduleRequestDataAttributesLayersItemsMembersItemsUser? = nil) {
            self.user = user
        }
    }
}
