public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_22

extension Datadog.Path.V2.Network.Dns {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Network.Dns {
    public var aggregate: Datadog.Path.V2.Network.Dns.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Network.Dns.Aggregate {
    public func list(
        from: Int64? = nil,
        to: Int64? = nil,
        groupBy: String? = nil,
        tags: String? = nil,
        query: String? = nil,
        limit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.SingleAggregatedDnsResponseArray {
        try await self.contract.v2.network.dns.aggregate.list(
            DatadogContracts15.V2.Network.Dns.Aggregate.Request.ListQuery(from: from, to: to, groupBy: groupBy, tags: tags, query: query, limit: limit)
        )
    }
}
