public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkEndpointConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GpuBenchmarkEndpointConfigAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GpuBenchmarkEndpointConfigData.TypeValue

        public init(attributes: Datadog.GpuBenchmarkEndpointConfigAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .gpuBenchmarkEndpointConfigs
        }

        private init(attributes: Datadog.GpuBenchmarkEndpointConfigAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GpuBenchmarkEndpointConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GpuBenchmarkEndpointConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkEndpointConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gpuBenchmarkEndpointConfigs = "gpu_benchmark_endpoint_configs"
    }
}
