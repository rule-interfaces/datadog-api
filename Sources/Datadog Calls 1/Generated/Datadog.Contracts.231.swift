import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Csm.Settings {
    public struct AgentlessHosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Settings {
    public var agentlessHosts: Datadog.Path.V2.Csm.Settings.AgentlessHosts { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Settings.AgentlessHosts {
    public func list(page: Int32? = nil, size: Int32? = nil, query: String? = nil) async throws(Datadog.Failure) -> Datadog.CsmAgentlessHostsResponse {
        try await self.contract.v2.csm.settings.agentlessHosts.list(DatadogContracts6.V2.Csm.Settings.AgentlessHosts.Request.ListQuery(page: page, size: size, query: query))
    }
}
