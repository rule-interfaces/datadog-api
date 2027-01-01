import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2.Events.Config {
    public struct Pipelines: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Events.Config {
    public var pipelines: Datadog.Path.V2.Events.Config.Pipelines { .init(contract: contract) }
}

extension Datadog.Path.V2.Events.Config.Pipelines {
    public func list() async throws(Datadog.Failure) -> Datadog.EventPipelinesListResponse { try await self.contract.v2.events.config.pipelines.list() }

    public func create(data: Datadog.EventPipelineCreateData) async throws(Datadog.Failure) -> Datadog.EventPipelineResponse {
        try await self.contract.v2.events.config.pipelines.create(DatadogContracts3.V2.Events.Config.Pipelines.Request.Create(data: data))
    }
}
