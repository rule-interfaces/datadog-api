public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkCreateAttributes
        public let type: Datadog.GpuBenchmarkCreateData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkCreateAttributes) {
            self.attributes = attributes
            self.type = .gpuBenchmarks
        }

        private init(attributes: Datadog.GpuBenchmarkCreateAttributes, type: Datadog.GpuBenchmarkCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarks = "gpu_benchmarks"
    }
}
