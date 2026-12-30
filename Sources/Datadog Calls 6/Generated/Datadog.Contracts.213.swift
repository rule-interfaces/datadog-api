public import Datadog_Calls_1
import Datadog_Contracts_24
public import Datadog_Types_3

extension Datadog.Path.V1.Tags {
    public struct Host: Sendable {
        package let contract: DatadogContracts.API
        package let hostName: String
    }
}

extension Datadog.Path.V1.Tags {
    public func host(_ hostName: String) -> Datadog.Path.V1.Tags.Host { .init(contract: contract, hostName: hostName) }
}

extension Datadog.Path.V1.Tags.Host {
    public func get(source: String? = nil) async throws(Datadog.Failure) -> Datadog.HostTags {
        try await self.contract.v1.tags.hosts.get(hostName: self.hostName, DatadogContracts24.V1.Tags.Hosts.Request.GetQuery(source: source))
    }

    public func update(source: String? = nil, host: String? = nil, tags: [String]? = nil) async throws(Datadog.Failure) -> Datadog.HostTags {
        try await self.contract.v1.tags.hosts.update(
            hostName: self.hostName,
            DatadogContracts24.V1.Tags.Hosts.Request.UpdateQuery(source: source),
            DatadogContracts24.V1.Tags.Hosts.Request.Update(host: host, tags: tags)
        )
    }

    public func replace(source: String? = nil, host: String? = nil, tags: [String]? = nil) async throws(Datadog.Failure) -> Datadog.HostTags {
        try await self.contract.v1.tags.hosts.replace(
            hostName: self.hostName,
            DatadogContracts24.V1.Tags.Hosts.Request.ReplaceQuery(source: source),
            DatadogContracts24.V1.Tags.Hosts.Request.Replace(host: host, tags: tags)
        )
    }

    public func delete(source: String? = nil) async throws(Datadog.Failure) {
        try await self.contract.v1.tags.hosts.delete(hostName: self.hostName, DatadogContracts24.V1.Tags.Hosts.Request.DeleteQuery(source: source))
    }
}
