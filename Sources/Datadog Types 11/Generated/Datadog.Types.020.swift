public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetCompleteData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkDatasetCompleteAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkDatasetCompleteData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkDatasetCompleteAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkDatasets
        }

        private init(attributes: Datadog.GpuBenchmarkDatasetCompleteAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkDatasetCompleteData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkDatasetCompleteData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkDatasetCompleteData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkDatasets = "gpu_benchmark_datasets"
    }
}
