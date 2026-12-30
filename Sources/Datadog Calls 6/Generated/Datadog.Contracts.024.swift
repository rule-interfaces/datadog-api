public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_9

extension Datadog.Path.V2.Provider {
    public struct Models: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Provider {
    public var models: Datadog.Path.V2.Provider.Models { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Provider.Models {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryListResponse { try await self.contract.v2.providers.models.list(id: self.id) }

    public func create(data: Datadog.AiGatewayModelCreateData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryResponse {
        try await self.contract.v2.providers.models.create(id: self.id, DatadogContracts16.V2.Providers.Models.Request.Create(data: data))
    }
}
