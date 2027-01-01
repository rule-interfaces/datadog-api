import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Csm.Settings.AgentlessHosts {
    public struct Facets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Settings.AgentlessHosts {
    public var facets: Datadog.Path.V2.Csm.Settings.AgentlessHosts.Facets { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Settings.AgentlessHosts.Facets {
    public func list() async throws(Datadog.Failure) -> Datadog.CsmAgentlessHostFacetsResponse { try await self.contract.v2.csm.settings.agentlessHosts.facets.list() }
}
