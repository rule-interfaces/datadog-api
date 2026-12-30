public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkDatasetCreateAttributes
        public let type: Datadog.GpuBenchmarkDatasetCreateData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkDatasetCreateAttributes) {
            self.attributes = attributes
            self.type = .gpuBenchmarkDatasets
        }

        private init(attributes: Datadog.GpuBenchmarkDatasetCreateAttributes, type: Datadog.GpuBenchmarkDatasetCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkDatasetCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkDatasetCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkDatasets = "gpu_benchmark_datasets"
    }
}
