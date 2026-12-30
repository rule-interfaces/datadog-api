public import Datadog_Calls_1
import Datadog_Contracts_24
public import Datadog_Types_8

extension Datadog.Path.V1.Tags {
    public struct Hosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Tags {
    public var hosts: Datadog.Path.V1.Tags.Hosts { .init(contract: contract) }
}

extension Datadog.Path.V1.Tags.Hosts {
    public func list(source: String? = nil) async throws(Datadog.Failure) -> Datadog.TagToHosts {
        try await self.contract.v1.tags.hosts.list(DatadogContracts24.V1.Tags.Hosts.Request.ListQuery(source: source))
    }
}
