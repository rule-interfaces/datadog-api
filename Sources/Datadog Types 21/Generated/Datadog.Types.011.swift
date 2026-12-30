public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkDataset

        public init(data: Datadog.GpuBenchmarkDataset) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunComparisonResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkRunComparisonData

        public init(data: Datadog.GpuBenchmarkRunComparisonData) {
            self.data = data
        }
    }
}
