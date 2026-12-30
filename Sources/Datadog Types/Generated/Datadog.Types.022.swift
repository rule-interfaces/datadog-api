public import Datadog_Types_1
public import Datadog_Types_24
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkRunData

        @inline(never)
        public init(data: Datadog.GpuBenchmarkRunData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GpuBenchmarkRunData]
        public var meta: Datadog.GpuBenchmarkListMeta?

        public init(data: [Datadog.GpuBenchmarkRunData], meta: Datadog.GpuBenchmarkListMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
