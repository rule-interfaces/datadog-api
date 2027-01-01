import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_16

extension Datadog.Path.V2.Events.Config {
    public struct PipelineOrder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Events.Config {
    public var pipelineOrder: Datadog.Path.V2.Events.Config.PipelineOrder { .init(contract: contract) }
}

extension Datadog.Path.V2.Events.Config.PipelineOrder {
    public func get() async throws(Datadog.Failure) -> Datadog.EventPipelineOrderResponse { try await self.contract.v2.events.config.pipelineOrder.get() }

    public func replace(data: Datadog.EventPipelineOrderUpdateData) async throws(Datadog.Failure) -> Datadog.EventPipelineOrderResponse {
        try await self.contract.v2.events.config.pipelineOrder.replace(DatadogContracts3.V2.Events.Config.PipelineOrder.Request.Replace(data: data))
    }
}
