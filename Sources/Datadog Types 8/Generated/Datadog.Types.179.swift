public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeTimeSlotDate: Hashable, Sendable, JSON.Coded {
        public var day: Int64
        public var hour: Int64
        public var minute: Int64
        public var month: Int64
        public var year: Int64

        public init(day: Int64, hour: Int64, minute: Int64, month: Int64, year: Int64) {
            self.day = day
            self.hour = hour
            self.minute = minute
            self.month = month
            self.year = year
        }
    }
}
