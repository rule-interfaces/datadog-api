public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistoryMetrics: Hashable, Sendable, JSON.Coded {
        public var denominator: Datadog.SLOHistoryMetricsSeries
        public var interval: Int64
        public var numerator: Datadog.SLOHistoryMetricsSeries
        public var query: String
        public var resType: String
        public var respVersion: Int64
        public var times: [Double]
        public var message: String?

        public init(
            denominator: Datadog.SLOHistoryMetricsSeries,
            interval: Int64,
            numerator: Datadog.SLOHistoryMetricsSeries,
            query: String,
            resType: String,
            respVersion: Int64,
            times: [Double],
            message: String? = nil
        ) {
            self.denominator = denominator
            self.interval = interval
            self.numerator = numerator
            self.query = query
            self.resType = resType
            self.respVersion = respVersion
            self.times = times
            self.message = message
        }
    }
}
