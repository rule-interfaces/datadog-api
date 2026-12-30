public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_4

extension Datadog.Path.V1.Logs.Config {
    public struct IndexOrder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Logs.Config {
    public var indexOrder: Datadog.Path.V1.Logs.Config.IndexOrder { .init(contract: contract) }
}

extension Datadog.Path.V1.Logs.Config.IndexOrder {
    public func get() async throws(Datadog.Failure) -> Datadog.LogsIndexesOrder { try await self.contract.v1.logs.config.indexOrder.get() }

    public func replace(indexNames: [String]) async throws(Datadog.Failure) -> Datadog.LogsIndexesOrder {
        try await self.contract.v1.logs.config.indexOrder.replace(DatadogContracts23.V1.Logs.Config.IndexOrder.Request.Replace(indexNames: indexNames))
    }
}
