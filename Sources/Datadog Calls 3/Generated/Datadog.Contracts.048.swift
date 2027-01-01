public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public struct Permanent: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public var permanent: Datadog.Path.V2.Rum.Application.RetentionFilters.Permanent { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters.Permanent {
    public func list() async throws(Datadog.Failure) -> Datadog.RUMPermanentRetentionFiltersResponse { try await self.contract.v2.rum.applications.retentionFilters.permanent.list(id: self.id) }
}
