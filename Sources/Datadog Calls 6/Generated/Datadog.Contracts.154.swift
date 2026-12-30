public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_4

extension Datadog.Path.V1.Logs.Config {
    public struct PipelineOrder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Logs.Config {
    public var pipelineOrder: Datadog.Path.V1.Logs.Config.PipelineOrder { .init(contract: contract) }
}

extension Datadog.Path.V1.Logs.Config.PipelineOrder {
    public func get() async throws(Datadog.Failure) -> Datadog.LogsPipelinesOrder { try await self.contract.v1.logs.config.pipelineOrder.get() }

    public func replace(pipelineIds: [String]) async throws(Datadog.Failure) -> Datadog.LogsPipelinesOrder {
        try await self.contract.v1.logs.config.pipelineOrder.replace(DatadogContracts23.V1.Logs.Config.PipelineOrder.Request.Replace(pipelineIds: pipelineIds))
    }
}
