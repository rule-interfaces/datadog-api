public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public struct Exclusion: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public var exclusion: Datadog.Path.V2.Rum.Application.RetentionFilters.Exclusion { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters.Exclusion {
    public func list() async throws(Datadog.Failure) -> Datadog.RUMExclusionFiltersResponse { try await self.contract.v2.rum.applications.retentionFilters.exclusion.list(id: self.id) }

    public func create(data: Datadog.RUMExclusionFilterCreateData) async throws(Datadog.Failure) -> Datadog.RUMExclusionFilterResponse {
        try await self.contract.v2.rum.applications.retentionFilters.exclusion.create(id: self.id, DatadogContracts18.V2.Rum.Applications.RetentionFilters.Exclusion.Request.Create(data: data))
    }
}
