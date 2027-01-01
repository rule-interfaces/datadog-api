import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Csm.Settings.Hosts {
    public struct Facets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Settings.Hosts {
    public var facets: Datadog.Path.V2.Csm.Settings.Hosts.Facets { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Settings.Hosts.Facets {
    public func list() async throws(Datadog.Failure) -> Datadog.CsmUnifiedHostFacetsResponse { try await self.contract.v2.csm.settings.hosts.facets.list() }
}
