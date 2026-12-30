public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_9

extension Datadog.Path.V2.Provider {
    public struct Model: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Provider {
    public var model: Datadog.Path.V2.Provider.Model { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Provider.Model {
    public func update(canonical: String, data: Datadog.AiGatewayModelUpdateData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryResponse {
        try await self.contract.v2.providers.modelValue.update(
            id: self.id,
            DatadogContracts16.V2.Providers.ModelValue.Request.UpdateQuery(canonical: canonical),
            DatadogContracts16.V2.Providers.ModelValue.Request.Update(data: data)
        )
    }

    public func delete(canonical: String) async throws(Datadog.Failure) {
        try await self.contract.v2.providers.modelValue.delete(id: self.id, DatadogContracts16.V2.Providers.ModelValue.Request.DeleteQuery(canonical: canonical))
    }
}
