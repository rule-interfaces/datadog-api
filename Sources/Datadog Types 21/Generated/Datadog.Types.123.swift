public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepComparisonData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkSweepComparisonAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkSweepComparisonData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkSweepComparisonAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkSweepComparisons
        }

        private init(attributes: Datadog.GpuBenchmarkSweepComparisonAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkSweepComparisonData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkSweepComparisonData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkSweepComparisonData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkSweepComparisons = "gpu_benchmark_sweep_comparisons"
    }
}
