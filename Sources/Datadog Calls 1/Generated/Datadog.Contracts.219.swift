import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Csm.Settings {
    public struct Hosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Settings {
    public var hosts: Datadog.Path.V2.Csm.Settings.Hosts { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Settings.Hosts {
    public func list(page: Int32? = nil, size: Int32? = nil, query: String? = nil) async throws(Datadog.Failure) -> Datadog.CsmUnifiedHostsResponse {
        try await self.contract.v2.csm.settings.hosts.list(DatadogContracts2.V2.Csm.Settings.Hosts.Request.ListQuery(page: page, size: size, query: query))
    }
}
