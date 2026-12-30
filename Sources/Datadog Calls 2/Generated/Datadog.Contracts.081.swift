public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu {
    public struct Benchmark: Sendable {
        package let contract: DatadogContracts.API
        package let benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu {
    public func benchmark(_ benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Gpu.Benchmark { .init(contract: contract, benchmarkId: benchmarkId) }
}

extension Datadog.Path.V2.Gpu.Benchmark {
    public func get() async throws(Datadog.Failure) -> Datadog.GpuBenchmarkResponse { try await self.contract.v2.gpu.benchmarks.get(benchmarkId: self.benchmarkId) }

    public func update(data: Datadog.GpuBenchmarkUpdateData) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkResponse {
        try await self.contract.v2.gpu.benchmarks.update(benchmarkId: self.benchmarkId, DatadogContracts10.V2.Gpu.Benchmarks.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.gpu.benchmarks.delete(benchmarkId: self.benchmarkId) }
}
