import Datadog_Contracts_8
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2.Events.Config {
    public struct Pipeline: Sendable {
        package let contract: DatadogContracts.API
        package let pipelineId: String
    }
}

extension Datadog.Path.V2.Events.Config {
    public func pipeline(_ pipelineId: String) -> Datadog.Path.V2.Events.Config.Pipeline { .init(contract: contract, pipelineId: pipelineId) }
}

extension Datadog.Path.V2.Events.Config.Pipeline {
    public func get() async throws(Datadog.Failure) -> Datadog.EventPipelineResponse { try await self.contract.v2.events.config.pipelines.get(pipelineId: self.pipelineId) }

    public func replace(data: Datadog.EventPipelineUpdateData) async throws(Datadog.Failure) -> Datadog.EventPipelineResponse {
        try await self.contract.v2.events.config.pipelines.replace(pipelineId: self.pipelineId, DatadogContracts8.V2.Events.Config.Pipelines.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.events.config.pipelines.delete(pipelineId: self.pipelineId) }
}
