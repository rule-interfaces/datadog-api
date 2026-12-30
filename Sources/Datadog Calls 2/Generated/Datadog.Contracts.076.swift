public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks {
    public struct Run: Sendable {
        package let contract: DatadogContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public func run(_ runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Gpu.Benchmarks.Run { .init(contract: contract, runId: runId) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Run {
    public func get() async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse { try await self.contract.v2.gpu.benchmarks.runs.get(runId: self.runId) }

    public func cancel() async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse { try await self.contract.v2.gpu.benchmarks.runs.cancel(runId: self.runId) }
}
