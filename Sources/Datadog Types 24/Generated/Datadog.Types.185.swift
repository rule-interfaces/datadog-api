public import Coder
public import Datadog_Types_1
public import Datadog_Types_23
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkSweepAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkSweepData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkSweepAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkSweeps
        }

        private init(attributes: Datadog.GpuBenchmarkSweepAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkSweepData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkSweepData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkSweepData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkSweeps = "gpu_benchmark_sweeps"
    }
}
