public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorOptionsCustomScheduleRecurrence: Hashable, Sendable, JSON.Coded {
        public var rrule: String?
        public var start: String?
        public var timezone: String?

        public init(rrule: String? = nil, start: String? = nil, timezone: String? = nil) {
            self.rrule = rrule
            self.start = start
            self.timezone = timezone
        }
    }
}
