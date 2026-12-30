public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks.Run {
    public struct EndpointConfig: Sendable {
        package let contract: DatadogContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Run {
    public var endpointConfig: Datadog.Path.V2.Gpu.Benchmarks.Run.EndpointConfig { .init(contract: contract, runId: runId) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Run.EndpointConfig {
    public func replace(data: Datadog.GpuBenchmarkEndpointConfigData) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse {
        try await self.contract.v2.gpu.benchmarks.runs.endpointConfig.replace(runId: self.runId, DatadogContracts10.V2.Gpu.Benchmarks.Runs.EndpointConfig.Request.Replace(data: data))
    }
}
