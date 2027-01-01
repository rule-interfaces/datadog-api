import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Csm.Settings.Hosts {
    public struct FacetInfo: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Settings.Hosts {
    public var facetInfo: Datadog.Path.V2.Csm.Settings.Hosts.FacetInfo { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Settings.Hosts.FacetInfo {
    public func get(facet: String, search: String? = nil, query: String? = nil) async throws(Datadog.Failure) -> Datadog.CsmHostFacetInfoResponse {
        try await self.contract.v2.csm.settings.hosts.facetInfo.get(DatadogContracts2.V2.Csm.Settings.Hosts.FacetInfo.Request.GetQuery(facet: facet, search: search, query: query))
    }
}
