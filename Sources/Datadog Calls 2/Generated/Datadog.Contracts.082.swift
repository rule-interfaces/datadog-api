public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmark {
    public struct Runs: Sendable {
        package let contract: DatadogContracts.API
        package let benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmark {
    public var runs: Datadog.Path.V2.Gpu.Benchmark.Runs { .init(contract: contract, benchmarkId: benchmarkId) }
}

extension Datadog.Path.V2.Gpu.Benchmark.Runs {
    public func list(
        filterSweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunsResponse {
        try await self.contract.v2.gpu.benchmarks.runs.list(
            benchmarkId: self.benchmarkId,
            DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.ListQuery(filterSweepId: filterSweepId, pageLimit: pageLimit, pageOffset: pageOffset)
        )
    }

    public func create(idempotencyKey: String? = nil) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkRunResponse {
        try await self.contract.v2.gpu.benchmarks.runs.create(benchmarkId: self.benchmarkId, DatadogContracts10.V2.Gpu.Benchmarks.Runs.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
