public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunComparisonData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkRunComparisonAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkRunComparisonData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkRunComparisonAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkRunComparisons
        }

        private init(attributes: Datadog.GpuBenchmarkRunComparisonAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkRunComparisonData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkRunComparisonData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkRunComparisonData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkRunComparisons = "gpu_benchmark_run_comparisons"
    }
}
