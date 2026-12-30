public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeTimeSlotResponse: Hashable, Sendable, JSON.Coded {
        public var duration: Int64
        public var id: String
        public var start: Datadog.SyntheticsDowntimeTimeSlotDate
        public var timezone: String
        public var name: String?
        public var recurrence: Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse?

        public init(
            duration: Int64,
            id: String,
            start: Datadog.SyntheticsDowntimeTimeSlotDate,
            timezone: String,
            name: String? = nil,
            recurrence: Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse? = nil
        ) {
            self.duration = duration
            self.id = id
            self.start = start
            self.timezone = timezone
            self.name = name
            self.recurrence = recurrence
        }
    }
}
