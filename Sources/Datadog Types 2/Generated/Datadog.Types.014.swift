public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeRecurrence: Hashable, Sendable, JSON.Coded {
        public var period: Int32?
        public var rrule: String?
        public var type: String?
        public var untilDate: Int64?
        public var untilOccurrences: Int32?
        public var weekDays: [String]?

        public init(period: Int32? = nil, rrule: String? = nil, type: String? = nil, untilDate: Int64? = nil, untilOccurrences: Int32? = nil, weekDays: [String]? = nil) {
            self.period = period
            self.rrule = rrule
            self.type = type
            self.untilDate = untilDate
            self.untilOccurrences = untilOccurrences
            self.weekDays = weekDays
        }
    }
}
