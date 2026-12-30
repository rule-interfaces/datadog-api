public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedules: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ScheduleListItem]?
        public var included: [Datadog.TeamReference]?
        public var meta: Datadog.SchedulesResponseMeta?

        public init(data: [Datadog.ScheduleListItem]? = nil, included: [Datadog.TeamReference]? = nil, meta: Datadog.SchedulesResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
