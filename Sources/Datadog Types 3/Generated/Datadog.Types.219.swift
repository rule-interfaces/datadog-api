public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDistribution: Hashable, Sendable, JSON.Coded {
        public var mean: Int64
        public var stddev: Int64?

        public init(mean: Int64, stddev: Int64? = nil) {
            self.mean = mean
            self.stddev = stddev
        }
    }
}
