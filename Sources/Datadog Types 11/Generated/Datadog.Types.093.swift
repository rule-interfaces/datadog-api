public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetPart: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkDatasetPartAttributes
        public var id: String
        public let type: Datadog.GpuBenchmarkDatasetPart.TypeValue

        public init(attributes: Datadog.GpuBenchmarkDatasetPartAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkDatasetParts
        }

        private init(attributes: Datadog.GpuBenchmarkDatasetPartAttributes, id: String, type: Datadog.GpuBenchmarkDatasetPart.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkDatasetPart.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkDatasetPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkDatasetParts = "gpu_benchmark_dataset_parts"
    }
}
