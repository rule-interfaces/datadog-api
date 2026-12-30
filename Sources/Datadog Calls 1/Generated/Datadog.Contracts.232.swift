import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Csm.Settings.AgentlessHosts {
    public struct FacetInfo: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Settings.AgentlessHosts {
    public var facetInfo: Datadog.Path.V2.Csm.Settings.AgentlessHosts.FacetInfo { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Settings.AgentlessHosts.FacetInfo {
    public func get(facet: String, search: String? = nil, query: String? = nil) async throws(Datadog.Failure) -> Datadog.CsmHostFacetInfoResponse {
        try await self.contract.v2.csm.settings.agentlessHosts.facetInfo.get(DatadogContracts6.V2.Csm.Settings.AgentlessHosts.FacetInfo.Request.GetQuery(facet: facet, search: search, query: query))
    }
}
