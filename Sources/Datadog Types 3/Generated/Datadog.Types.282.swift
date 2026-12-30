public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkLatencyStats: Hashable, Sendable, JSON.Coded {
        public var mean: Double?
        public var p50: Double?
        public var p90: Double?
        public var p99: Double?
        public var std: Double?

        public init(mean: Double? = nil, p50: Double? = nil, p90: Double? = nil, p99: Double? = nil, std: Double? = nil) {
            self.mean = mean
            self.p50 = p50
            self.p90 = p90
            self.p99 = p99
            self.std = std
        }
    }
}
