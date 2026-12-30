public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_20

extension Datadog.Path.V2.SecurityMonitoring {
    public struct EntityContext: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var entityContext: Datadog.Path.V2.SecurityMonitoring.EntityContext { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.EntityContext {
    public func list(
        query: String? = nil,
        from: String? = nil,
        to: String? = nil,
        asOf: String? = nil,
        limit: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.EntityContextResponse {
        try await self.contract.v2.securityMonitoring.entityContext.list(
            DatadogContracts2.V2.SecurityMonitoring.EntityContext.Request.ListQuery(query: query, from: from, to: to, asOf: asOf, limit: limit, pageToken: pageToken)
        )
    }
}
