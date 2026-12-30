public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_9

extension Datadog.Path.V2.Provider {
    public struct ModelStep: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
        package let canonical: String
    }
}

extension Datadog.Path.V2.Provider {
    public func model(_ canonical: String) -> Datadog.Path.V2.Provider.ModelStep { .init(contract: contract, id: id, canonical: canonical) }
}

extension Datadog.Path.V2.Provider.ModelStep {
    public func update(data: Datadog.AiGatewayModelUpdateData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryResponse {
        try await self.contract.v2.providers.models.update(id: self.id, canonical: self.canonical, DatadogContracts16.V2.Providers.Models.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.providers.models.delete(id: self.id, canonical: self.canonical) }
}
