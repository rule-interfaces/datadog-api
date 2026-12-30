public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeScheduleRecurrencesUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var recurrences: [Datadog.DowntimeScheduleRecurrenceCreateUpdateRequest]?
        public var timezone: String?

        public init(recurrences: [Datadog.DowntimeScheduleRecurrenceCreateUpdateRequest]? = nil, timezone: String? = nil) {
            self.recurrences = recurrences
            self.timezone = timezone
        }
    }
}
