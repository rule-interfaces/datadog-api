public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkConnectionTestCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkConnectionTestCreateAttributes
        public let type: Datadog.GpuBenchmarkConnectionTestCreateData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkConnectionTestCreateAttributes) {
            self.attributes = attributes
            self.type = .gpuBenchmarkConnectionTests
        }

        private init(attributes: Datadog.GpuBenchmarkConnectionTestCreateAttributes, type: Datadog.GpuBenchmarkConnectionTestCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkConnectionTestCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkConnectionTestCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkConnectionTests = "gpu_benchmark_connection_tests"
    }
}
