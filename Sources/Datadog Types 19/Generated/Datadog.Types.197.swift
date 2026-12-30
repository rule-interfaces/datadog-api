public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallRespondersDataRelationships: Hashable, Sendable, JSON.Coded {
        public var responders: Datadog.ScheduleOnCallRespondersDataRelationshipsResponders?
        public var schedule: Datadog.ScheduleOnCallRespondersDataRelationshipsSchedule?

        public init(responders: Datadog.ScheduleOnCallRespondersDataRelationshipsResponders? = nil, schedule: Datadog.ScheduleOnCallRespondersDataRelationshipsSchedule? = nil) {
            self.responders = responders
            self.schedule = schedule
        }
    }
}
