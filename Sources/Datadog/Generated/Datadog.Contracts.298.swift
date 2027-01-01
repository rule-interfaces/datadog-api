public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_10

extension Datadog.Path.V1.Slo {
    public struct CanDelete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Slo {
    public var canDelete: Datadog.Path.V1.Slo.CanDelete { .init(contract: contract) }
}

extension Datadog.Path.V1.Slo.CanDelete {
    public func get(ids: String) async throws(Datadog.Failure) -> Datadog.CheckCanDeleteSLOResponse {
        try await self.contract.v1.slo.canDelete.get(DatadogContracts14.V1.Slo.CanDelete.Request.GetQuery(ids: ids))
    }
}
