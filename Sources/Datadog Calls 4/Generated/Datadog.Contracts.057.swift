public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Application {
    public struct RetentionFilter: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
        package let rfId: String
    }
}

extension Datadog.Path.V2.Rum.Application {
    public func retentionFilter(_ rfId: String) -> Datadog.Path.V2.Rum.Application.RetentionFilter { .init(contract: contract, id: id, rfId: rfId) }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilter {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterResponse { try await self.contract.v2.rum.applications.retentionFilters.get(id: self.id, rfId: self.rfId) }

    public func update(data: Datadog.RUMRetentionFilterUpdateData) async throws(Datadog.Failure) -> Datadog.RUMRetentionFilterResponse {
        try await self.contract.v2.rum.applications.retentionFilters.update(id: self.id, rfId: self.rfId, DatadogContracts18.V2.Rum.Applications.RetentionFilters.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.applications.retentionFilters.delete(id: self.id, rfId: self.rfId) }
}
