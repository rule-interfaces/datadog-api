public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Gpu.Benchmarks {
    public struct Dataset: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public func dataset(_ datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Gpu.Benchmarks.Dataset { .init(contract: contract, datasetId: datasetId) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Dataset {
    public func get() async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetResponse { try await self.contract.v2.gpu.benchmarks.datasets.get(datasetId: self.datasetId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.gpu.benchmarks.datasets.delete(datasetId: self.datasetId) }

    public func complete(data: Datadog.GpuBenchmarkDatasetCompleteData) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetResponse {
        try await self.contract.v2.gpu.benchmarks.datasets.complete(datasetId: self.datasetId, DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.Complete(data: data))
    }
}
