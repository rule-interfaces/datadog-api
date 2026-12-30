public import Coder
public import Datadog_Types
public import Datadog_Types_21
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EndpointConfig: EndpointConfig.Interface, Sendable {
        public protocol Interface {
            func replace(
                runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse
        }
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig: HTTP.Interface {}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/gpu/benchmarks/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "endpoint_config"
        HTTP.Body.json(DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig {
    public enum Request {}
}

extension DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkEndpointConfigData

        public init(data: Datadog.GpuBenchmarkEndpointConfigData) {
            self.data = data
        }
    }
}
