public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupFindingsBySeverity: Hashable, Sendable, JSON.Coded {
        public var critical: Int64
        public var high: Int64
        public var info: Int64
        public var low: Int64
        public var medium: Int64
        public var none: Int64
        public var unknown: Int64

        public init(critical: Int64, high: Int64, info: Int64, low: Int64, medium: Int64, none: Int64, unknown: Int64) {
            self.critical = critical
            self.high = high
            self.info = info
            self.low = low
            self.medium = medium
            self.none = none
            self.unknown = unknown
        }
    }
}
