public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsUptime: Hashable, Sendable, JSON.Coded {
        public var errors: [Datadog.SLOHistoryResponseErrorWithType]?
        public var group: String?
        public var history: [[Double]]?
        public var spanPrecision: Double?
        public var uptime: Double?

        public init(errors: [Datadog.SLOHistoryResponseErrorWithType]? = nil, group: String? = nil, history: [[Double]]? = nil, spanPrecision: Double? = nil, uptime: Double? = nil) {
            self.errors = errors
            self.group = group
            self.history = history
            self.spanPrecision = spanPrecision
            self.uptime = uptime
        }
    }
}
