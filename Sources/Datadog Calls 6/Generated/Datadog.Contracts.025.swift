public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_16

extension Datadog.Path.V2.Provider.Models {
    public struct Bulk: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Provider.Models {
    public var bulk: Datadog.Path.V2.Provider.Models.Bulk { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Provider.Models.Bulk {
    public func create(data: Datadog.AiGatewayModelsBulkCreateData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryListResponse {
        try await self.contract.v2.providers.models.bulk.create(id: self.id, DatadogContracts16.V2.Providers.Models.Bulk.Request.Create(data: data))
    }
}
