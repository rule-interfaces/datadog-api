public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfiguredScheduleTargetRelationships: Hashable, Sendable, JSON.Coded {
        public var schedule: Datadog.ConfiguredScheduleTargetRelationshipsSchedule

        public init(schedule: Datadog.ConfiguredScheduleTargetRelationshipsSchedule) {
            self.schedule = schedule
        }
    }
}
