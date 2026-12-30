public import Datadog_Calls_1
public import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_21

extension Datadog.Path.V2.SecurityMonitoring.EntityContext {
    public struct RecentlyUpdated: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.EntityContext {
    public var recentlyUpdated: Datadog.Path.V2.SecurityMonitoring.EntityContext.RecentlyUpdated { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.EntityContext.RecentlyUpdated {
    public func list(
        query: String? = nil,
        from: String? = nil,
        to: String? = nil,
        limit: Int64? = nil,
        revisions: DatadogContracts2.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery.Revisions? = nil
    ) async throws(Datadog.Failure) -> Datadog.RecentlyUpdatedEntitiesResponse {
        try await self.contract.v2.securityMonitoring.entityContext.recentlyUpdated.list(
            DatadogContracts2.V2.SecurityMonitoring.EntityContext.RecentlyUpdated.Request.ListQuery(query: query, from: from, to: to, limit: limit, revisions: revisions)
        )
    }
}
