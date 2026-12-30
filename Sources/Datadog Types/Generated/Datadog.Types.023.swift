public import Datadog_Types_1
public import Datadog_Types_24
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkSweepData

        public init(data: Datadog.GpuBenchmarkSweepData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GpuBenchmarkSweepData]
        public var meta: Datadog.GpuBenchmarkListMeta?

        public init(data: [Datadog.GpuBenchmarkSweepData], meta: Datadog.GpuBenchmarkListMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
