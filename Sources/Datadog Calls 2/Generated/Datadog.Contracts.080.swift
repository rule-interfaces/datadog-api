public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks.Sweep {
    public struct Compare: Sendable {
        package let contract: DatadogContracts.API
        package let sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Sweep {
    public var compare: Datadog.Path.V2.Gpu.Benchmarks.Sweep.Compare { .init(contract: contract, sweepId: sweepId) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Sweep.Compare {
    public func get(with: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepComparisonResponse {
        try await self.contract.v2.gpu.benchmarks.sweeps.compare.get(sweepId: self.sweepId, DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Compare.Request.GetQuery(with: with))
    }
}
