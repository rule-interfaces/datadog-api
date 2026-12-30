public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Resource {
    public struct History: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
    }
}

extension Datadog.Path.V2.Security.Resource {
    public var history: Datadog.Path.V2.Security.Resource.History { .init(contract: contract, resourceId: resourceId) }
}

extension Datadog.Path.V2.Security.Resource.History {
    public func list(cursor: String? = nil, limit: Int32? = nil) async throws(Datadog.Failure) -> Datadog.OwnershipHistoryResponse {
        try await self.contract.v2.security.ownership.history.list(
            resourceId: self.resourceId,
            DatadogContracts1.V2.Security.Ownership.History.Request.ListResourceIdQuery(cursor: cursor, limit: limit)
        )
    }
}
