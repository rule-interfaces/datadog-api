public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistoryMetricsSeries: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var sum: Double
        public var values: [Double]
        public var metadata: Datadog.SLOHistoryMetricsSeriesMetadata?

        public init(count: Int64, sum: Double, values: [Double], metadata: Datadog.SLOHistoryMetricsSeriesMetadata? = nil) {
            self.count = count
            self.sum = sum
            self.values = values
            self.metadata = metadata
        }
    }
}
