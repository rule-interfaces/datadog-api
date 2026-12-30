public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2.ObsPipelines {
    public struct Pipeline: Sendable {
        package let contract: DatadogContracts.API
        package let pipelineId: String
    }
}

extension Datadog.Path.V2.ObsPipelines {
    public func pipeline(_ pipelineId: String) -> Datadog.Path.V2.ObsPipelines.Pipeline { .init(contract: contract, pipelineId: pipelineId) }
}

extension Datadog.Path.V2.ObsPipelines.Pipeline {
    public func get() async throws(Datadog.Failure) -> Datadog.ObservabilityPipeline { try await self.contract.v2.obsPipelines.pipelines.get(pipelineId: self.pipelineId) }

    public func replace(data: Datadog.ObservabilityPipelineData) async throws(Datadog.Failure) -> Datadog.ObservabilityPipeline {
        try await self.contract.v2.obsPipelines.pipelines.replace(pipelineId: self.pipelineId, DatadogContracts15.V2.ObsPipelines.Pipelines.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.obsPipelines.pipelines.delete(pipelineId: self.pipelineId) }
}
