public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsInterval: Hashable, Sendable, JSON.Coded {
        public var milliseconds: Int64?
        public var startTime: Int64?
        public var times: [Int64]?
        public var type: String?

        public init(milliseconds: Int64? = nil, startTime: Int64? = nil, times: [Int64]? = nil, type: String? = nil) {
            self.milliseconds = milliseconds
            self.startTime = startTime
            self.times = times
            self.type = type
        }
    }
}
