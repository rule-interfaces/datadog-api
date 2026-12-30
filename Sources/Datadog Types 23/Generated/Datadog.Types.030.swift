public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkConnectionTestResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkConnectionTestData

        public init(data: Datadog.GpuBenchmarkConnectionTestData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GpuBenchmarkData]
        public var meta: Datadog.GpuBenchmarkListMeta?

        public init(data: [Datadog.GpuBenchmarkData], meta: Datadog.GpuBenchmarkListMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
