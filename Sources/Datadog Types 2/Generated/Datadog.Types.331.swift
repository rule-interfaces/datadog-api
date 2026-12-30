public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeScheduleRecurrenceCreateUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var duration: String
        public var rrule: String
        public var start: String?
        @Rest
        public var additional: [String: JSON]

        public init(duration: String, rrule: String, start: String? = nil, additional: [String: JSON] = [:]) {
            self.duration = duration
            self.rrule = rrule
            self.start = start
            self.additional = additional
        }
    }
}
