public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_21

extension Datadog.Path.V2.Gpu.Benchmarks {
    public struct Datasets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public var datasets: Datadog.Path.V2.Gpu.Benchmarks.Datasets { .init(contract: contract) }
}

extension Datadog.Path.V2.Gpu.Benchmarks.Datasets {
    public func list(pageLimit: Int64? = nil, pageOffset: Int64? = nil) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetsResponse {
        try await self.contract.v2.gpu.benchmarks.datasets.list(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.ListQuery(pageLimit: pageLimit, pageOffset: pageOffset))
    }

    public func create(data: Datadog.GpuBenchmarkDatasetCreateData) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkDatasetResponse {
        try await self.contract.v2.gpu.benchmarks.datasets.create(DatadogContracts10.V2.Gpu.Benchmarks.Datasets.Request.Create(data: data))
    }
}
