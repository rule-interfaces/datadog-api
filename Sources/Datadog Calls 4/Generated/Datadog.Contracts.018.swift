public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18

extension Datadog.Path.V2.Rum.Operations.ByName {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let name: String
    }
}

extension Datadog.Path.V2.Rum.Operations.ByName {
    public func callAsFunction(_ name: String) -> Datadog.Path.V2.Rum.Operations.ByName.Item { .init(contract: contract, name: name) }
}

extension Datadog.Path.V2.Rum.Operations.ByName.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMOperationResponse { try await self.contract.v2.rum.operations.byName.get(name: self.name) }
}
