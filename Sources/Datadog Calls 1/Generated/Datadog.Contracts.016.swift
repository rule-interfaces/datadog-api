public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.Unstable.Fleet.Agent {
    public struct Tracers: Sendable {
        package let contract: DatadogContracts.API
        package let agentKey: String
    }
}

extension Datadog.Path.Unstable.Fleet.Agent {
    public var tracers: Datadog.Path.Unstable.Fleet.Agent.Tracers { .init(contract: contract, agentKey: agentKey) }
}

extension Datadog.Path.Unstable.Fleet.Agent.Tracers {
    public func list(pageNumber: Int64? = nil, pageSize: Int64? = nil, sortAttribute: String? = nil, sortDescending: Bool? = nil) async throws(Datadog.Failure) -> Datadog.FleetTracersResponse {
        try await self.contract.unstable.fleet.agents.tracers.list(
            agentKey: self.agentKey,
            DatadogContracts.API.Unstable.Fleet.Agents.Tracers.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, sortAttribute: sortAttribute, sortDescending: sortDescending)
        )
    }
}
