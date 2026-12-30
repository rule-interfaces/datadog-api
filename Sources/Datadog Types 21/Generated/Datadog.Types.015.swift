public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkUpdateAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkUpdateData.TypeValue

        @inline(never)
        public init(attributes: Datadog.GpuBenchmarkUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarks
        }

        private init(attributes: Datadog.GpuBenchmarkUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarks = "gpu_benchmarks"
    }
}
