public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkData.TypeValue

        @inline(never)
        public init(attributes: Datadog.GpuBenchmarkAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarks
        }

        private init(attributes: Datadog.GpuBenchmarkAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarks = "gpu_benchmarks"
    }
}
