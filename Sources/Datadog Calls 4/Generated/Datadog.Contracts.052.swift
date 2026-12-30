public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Application {
    public struct RetentionFilters: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Application {
    public var retentionFilters: Datadog.Path.V2.Rum.Application.RetentionFilters { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public func list() async throws(Datadog.Failure) -> Datadog.RUMRetentionFiltersResponse { try await self.contract.v2.rum.applications.retentionFilters.list(id: self.id) }

    public func create(data: Datadog.RUMRetentionFilterCreateData) async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterResponse {
        try await self.contract.v2.rum.applications.retentionFilters.create(id: self.id, DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request.Create(data: data))
    }
}
