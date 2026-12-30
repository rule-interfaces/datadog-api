public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkSweepCreateAttributes
        public let type: Datadog.GpuBenchmarkSweepCreateData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkSweepCreateAttributes) {
            self.attributes = attributes
            self.type = .gpuBenchmarkSweeps
        }

        private init(attributes: Datadog.GpuBenchmarkSweepCreateAttributes, type: Datadog.GpuBenchmarkSweepCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkSweepCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkSweepCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkSweeps = "gpu_benchmark_sweeps"
    }
}
