public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_13
public import Datadog_Types_6

extension Datadog.Path.V2.Rum.Application.Relationships {
    public struct RetentionFilters: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Application.Relationships {
    public var retentionFilters: Datadog.Path.V2.Rum.Application.Relationships.RetentionFilters { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Application.Relationships.RetentionFilters {
    public func update(data: [Datadog.RUMRetentionFiltersOrderData]? = nil) async throws(Datadog.Failure) -> Datadog.RUMRetentionFiltersOrderResponse {
        try await self.contract.v2.rum.applications.relationships.retentionFilters.update(id: self.id, DatadogContracts18.V2.Rum.Applications.Relationships.RetentionFilters.Request.Update(data: data))
    }
}
