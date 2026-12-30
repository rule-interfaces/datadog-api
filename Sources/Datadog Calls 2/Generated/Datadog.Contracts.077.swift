public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks.Run {
    public struct Compare: Sendable {
        package let contract: DatadogContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Run {
    public var compare: Datadog.Path.V2.Gpu.Benchmarks.Run.Compare { .init(contract: contract, runId: runId) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Run.Compare {
    public func get(with: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunComparisonResponse {
        try await self.contract.v2.gpu.benchmarks.runs.compare.get(runId: self.runId, DatadogContracts10.V2.Gpu.Benchmarks.Runs.Compare.Request.GetQuery(with: with))
    }
}
