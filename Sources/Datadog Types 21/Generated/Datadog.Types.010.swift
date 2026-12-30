public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GpuBenchmarkDataset]
        public var meta: Datadog.GpuBenchmarkDatasetsResponseMeta

        public init(data: [Datadog.GpuBenchmarkDataset], meta: Datadog.GpuBenchmarkDatasetsResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
