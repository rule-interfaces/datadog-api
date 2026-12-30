public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeScheduleRecurrencesResponse: Hashable, Sendable, JSON.Coded {
        public var recurrences: [Datadog.DowntimeScheduleRecurrenceResponse]
        public var currentDowntime: Datadog.DowntimeScheduleCurrentDowntimeResponse?
        public var timezone: String?

        public init(recurrences: [Datadog.DowntimeScheduleRecurrenceResponse], currentDowntime: Datadog.DowntimeScheduleCurrentDowntimeResponse? = nil, timezone: String? = nil) {
            self.recurrences = recurrences
            self.currentDowntime = currentDowntime
            self.timezone = timezone
        }
    }
}
