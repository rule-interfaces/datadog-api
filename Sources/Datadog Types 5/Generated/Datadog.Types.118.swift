public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorOptionsSchedulingOptionsEvaluationWindow: Hashable, Sendable, JSON.Coded {
        public var dayStarts: String?
        public var hourStarts: Int32?
        public var monthStarts: Int32?
        public var timezone: String?

        public init(dayStarts: String? = nil, hourStarts: Int32? = nil, monthStarts: Int32? = nil, timezone: String? = nil) {
            self.dayStarts = dayStarts
            self.hourStarts = hourStarts
            self.monthStarts = monthStarts
            self.timezone = timezone
        }
    }
}
