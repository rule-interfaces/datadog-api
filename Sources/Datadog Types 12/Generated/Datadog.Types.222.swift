public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorOptionsCustomSchedule: Hashable, Sendable, JSON.Coded {
        public var recurrences: [Datadog.MonitorOptionsCustomScheduleRecurrence]?

        public init(recurrences: [Datadog.MonitorOptionsCustomScheduleRecurrence]? = nil) {
            self.recurrences = recurrences
        }
    }
}
