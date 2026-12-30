public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_21

extension Datadog.Path.V2.Security.OwnershipStep {
    public struct History: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
        package let ownerType: String
    }
}

extension Datadog.Path.V2.Security.OwnershipStep {
    public var history: Datadog.Path.V2.Security.OwnershipStep.History { .init(contract: contract, resourceId: resourceId, ownerType: ownerType) }
}

extension Datadog.Path.V2.Security.OwnershipStep.History {
    public func list(cursor: String? = nil, limit: Int32? = nil) async throws(Datadog.Failure) -> Datadog.OwnershipHistoryResponse {
        try await self.contract.v2.security.ownership.history.list(
            resourceId: self.resourceId,
            ownerType: self.ownerType,
            DatadogContracts1.V2.Security.Ownership.History.Request.ListResourceIdOwnerTypeQuery(cursor: cursor, limit: limit)
        )
    }
}
