public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkConnectionTestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkConnectionTestAttributes
        public var id: String
        public let type: Datadog.GpuBenchmarkConnectionTestData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkConnectionTestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkConnectionTests
        }

        private init(attributes: Datadog.GpuBenchmarkConnectionTestAttributes, id: String, type: Datadog.GpuBenchmarkConnectionTestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkConnectionTestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkConnectionTestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkConnectionTests = "gpu_benchmark_connection_tests"
    }
}
