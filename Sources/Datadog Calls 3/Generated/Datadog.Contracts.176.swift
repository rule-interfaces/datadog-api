public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2.ObsPipelines {
    public struct Pipelines: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ObsPipelines {
    public var pipelines: Datadog.Path.V2.ObsPipelines.Pipelines { .init(contract: contract) }
}

extension Datadog.Path.V2.ObsPipelines.Pipelines {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListPipelinesResponse {
        try await self.contract.v2.obsPipelines.pipelines.list(DatadogContracts15.V2.ObsPipelines.Pipelines.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber))
    }

    public func create(data: Datadog.ObservabilityPipelineSpecData) async throws(Datadog.Failure) -> Datadog.ObservabilityPipeline {
        try await self.contract.v2.obsPipelines.pipelines.create(DatadogContracts15.V2.ObsPipelines.Pipelines.Request.Create(data: data))
    }
}
