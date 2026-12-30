public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallResponderDataRelationships: Hashable, Sendable, JSON.Coded {
        public var shifts: Datadog.ScheduleOnCallResponderDataRelationshipsShifts?

        public init(shifts: Datadog.ScheduleOnCallResponderDataRelationshipsShifts? = nil) {
            self.shifts = shifts
        }
    }
}
