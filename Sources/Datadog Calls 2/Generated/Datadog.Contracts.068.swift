public import Datadog_Calls_1
public import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Gpu {
    public struct Benchmarks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Gpu {
    public var benchmarks: Datadog.Path.V2.Gpu.Benchmarks { .init(contract: contract) }
}

extension Datadog.Path.V2.Gpu.Benchmarks {
    public func list(
        filterName: String? = nil,
        filterDeploymentSource: DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentSource? = nil,
        filterDeploymentTagKey: DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery.FilterDeploymentTagKey? = nil,
        filterDeploymentName: String? = nil,
        filterDeploymentEnv: String? = nil,
        filterDeploymentNamespace: String? = nil,
        filterDeploymentDatacenter: String? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.GpuBenchmarksResponse {
        try await self.contract.v2.gpu.benchmarks.list(
            DatadogContracts10.V2.Gpu.Benchmarks.Request.ListQuery(
                filterName: filterName,
                filterDeploymentSource: filterDeploymentSource,
                filterDeploymentTagKey: filterDeploymentTagKey,
                filterDeploymentName: filterDeploymentName,
                filterDeploymentEnv: filterDeploymentEnv,
                filterDeploymentNamespace: filterDeploymentNamespace,
                filterDeploymentDatacenter: filterDeploymentDatacenter,
                pageLimit: pageLimit,
                pageOffset: pageOffset
            )
        )
    }

    public func create(data: Datadog.GpuBenchmarkCreateData) async throws(Datadog.Failure) -> Datadog.GpuBenchmarkResponse {
        try await self.contract.v2.gpu.benchmarks.create(DatadogContracts10.V2.Gpu.Benchmarks.Request.Create(data: data))
    }
}
