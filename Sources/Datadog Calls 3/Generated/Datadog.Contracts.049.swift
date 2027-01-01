public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public struct ExclusionStep: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
        package let efId: String
    }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public func exclusion(_ efId: String) -> Datadog.Path.V2.Rum.Application.RetentionFilters.ExclusionStep { .init(contract: contract, id: id, efId: efId) }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters.ExclusionStep {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMExclusionFilterResponse { try await self.contract.v2.rum.applications.retentionFilters.exclusion.get(id: self.id, efId: self.efId) }

    public func update(data: Datadog.RUMExclusionFilterUpdateData) async throws(Datadog.Failure) -> Datadog.RUMExclusionFilterResponse {
        try await self.contract.v2.rum.applications.retentionFilters.exclusion.update(
            id: self.id,
            efId: self.efId,
            DatadogContracts10.V2.Rum.Applications.RetentionFilters.Exclusion.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.applications.retentionFilters.exclusion.delete(id: self.id, efId: self.efId) }
}
