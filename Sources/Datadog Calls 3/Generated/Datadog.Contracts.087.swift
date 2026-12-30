public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_17

extension Datadog.Path.V2.Logs.Config {
    public struct ArchiveOrder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Config {
    public var archiveOrder: Datadog.Path.V2.Logs.Config.ArchiveOrder { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Config.ArchiveOrder {
    public func get() async throws(Datadog.Failure) -> Datadog.LogsArchiveOrder { try await self.contract.v2.logs.config.archiveOrder.get() }

    public func replace(data: Datadog.LogsArchiveOrderDefinition? = nil) async throws(Datadog.Failure) -> Datadog.LogsArchiveOrder {
        try await self.contract.v2.logs.config.archiveOrder.replace(DatadogContracts14.V2.Logs.Config.ArchiveOrder.Request.Replace(data: data))
    }
}
