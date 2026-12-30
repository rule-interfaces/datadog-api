public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks {
    public struct Sweep: Sendable {
        package let contract: DatadogContracts.API
        package let sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public func sweep(_ sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Gpu.Benchmarks.Sweep { .init(contract: contract, sweepId: sweepId) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Sweep {
    public func get() async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepResponse { try await self.contract.v2.gpu.benchmarks.sweeps.get(sweepId: self.sweepId) }

    public func cancel() async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepResponse { try await self.contract.v2.gpu.benchmarks.sweeps.cancel(sweepId: self.sweepId) }
}
