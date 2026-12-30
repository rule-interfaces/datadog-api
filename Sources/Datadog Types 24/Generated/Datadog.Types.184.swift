public import Coder
public import Datadog_Types_1
public import Datadog_Types_23
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkRunAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkRunData.TypeValue

        @inline(never)
        public init(attributes: Datadog.GpuBenchmarkRunAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkRuns
        }

        private init(attributes: Datadog.GpuBenchmarkRunAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkRunData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkRunData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkRunData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkRuns = "gpu_benchmark_runs"
    }
}
