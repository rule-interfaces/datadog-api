public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeScheduleRecurrenceResponse: Hashable, Sendable, JSON.Coded {
        public var duration: String?
        public var rrule: String?
        public var start: String?

        public init(duration: String? = nil, rrule: String? = nil, start: String? = nil) {
            self.duration = duration
            self.rrule = rrule
            self.start = start
        }
    }
}
