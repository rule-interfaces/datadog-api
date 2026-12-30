public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmark {
    public struct Sweeps: Sendable {
        package let contract: DatadogContracts.API
        package let benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmark {
    public var sweeps: Datadog.Path.V2.Gpu.Benchmark.Sweeps { .init(contract: contract, benchmarkId: benchmarkId) }
}

extension Datadog.Path.V2.Gpu.Benchmark.Sweeps {
    public func list(pageLimit: Int64? = nil, pageOffset: Int64? = nil) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepsResponse {
        try await self.contract.v2.gpu.benchmarks.sweeps.list(
            benchmarkId: self.benchmarkId,
            DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.ListQuery(pageLimit: pageLimit, pageOffset: pageOffset)
        )
    }

    public func create(data: Datadog.GpuBenchmarkSweepCreateData, idempotencyKey: String? = nil) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkSweepResponse {
        try await self.contract.v2.gpu.benchmarks.sweeps.create(
            benchmarkId: self.benchmarkId,
            DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            DatadogContracts10.V2.Gpu.Benchmarks.Sweeps.Request.Create(data: data)
        )
    }
}
