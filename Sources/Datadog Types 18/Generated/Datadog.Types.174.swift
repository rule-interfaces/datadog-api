public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsTimeseriesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var intervals: [Datadog.ProductAnalyticsInterval]?
        public var series: [Datadog.ProductAnalyticsSerie]?
        public var times: [Int64]?
        public var values: [[Double?]]?

        public init(intervals: [Datadog.ProductAnalyticsInterval]? = nil, series: [Datadog.ProductAnalyticsSerie]? = nil, times: [Int64]? = nil, values: [[Double?]]? = nil) {
            self.intervals = intervals
            self.series = series
            self.times = times
            self.values = values
        }
    }
}
