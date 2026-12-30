public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public struct PermanentStep: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
        package let permanentRfId: String
    }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters {
    public func permanent(_ permanentRfId: String) -> Datadog.Path.V2.Rum.Application.RetentionFilters.PermanentStep { .init(contract: contract, id: id, permanentRfId: permanentRfId) }
}

extension Datadog.Path.V2.Rum.Application.RetentionFilters.PermanentStep {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMPermanentRetentionFilterResponse {
        try await self.contract.v2.rum.applications.retentionFilters.permanent.get(id: self.id, permanentRfId: self.permanentRfId)
    }

    public func update(data: Datadog.RUMPermanentRetentionFilterUpdateData) async throws(Datadog.Failure) -> Datadog.RUMPermanentRetentionFilterResponse {
        try await self.contract.v2.rum.applications.retentionFilters.permanent.update(
            id: self.id,
            permanentRfId: self.permanentRfId,
            DatadogContracts18.V2.Rum.Applications.RetentionFilters.Permanent.Request.Update(data: data)
        )
    }
}
