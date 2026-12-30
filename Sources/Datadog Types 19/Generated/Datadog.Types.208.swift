public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var series: [Datadog.TimeseriesResponseSeries]?
        public var times: [Int64]?
        public var values: [[Double?]]?

        public init(series: [Datadog.TimeseriesResponseSeries]? = nil, times: [Int64]? = nil, values: [[Double?]]? = nil) {
            self.series = series
            self.times = times
            self.values = values
        }
    }
}
