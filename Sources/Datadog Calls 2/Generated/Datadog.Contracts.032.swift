public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_20

extension Datadog.Path.V2.Fleet {
    public struct Agents: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet {
    public var agents: Datadog.Path.V2.Fleet.Agents { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.Agents {
    public func list(
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        filter: String? = nil,
        tags: String? = nil,
        sortAttribute: String? = nil,
        sortDescending: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.FleetAgentsV2Response {
        try await self.contract.v2.fleet.agents.list(
            DatadogContracts9.V2.Fleet.Agents.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, filter: filter, tags: tags, sortAttribute: sortAttribute, sortDescending: sortDescending)
        )
    }
}
