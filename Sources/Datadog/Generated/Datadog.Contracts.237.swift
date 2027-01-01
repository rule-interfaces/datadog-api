public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_21

extension Datadog.Path.V1 {
    public struct Hosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var hosts: Datadog.Path.V1.Hosts { .init(contract: contract) }
}

extension Datadog.Path.V1.Hosts {
    public func list(
        filter: String? = nil,
        sortField: String? = nil,
        sortDir: String? = nil,
        start: Int64? = nil,
        count: Int64? = nil,
        from: Int64? = nil,
        includeMutedHostsData: Bool? = nil,
        includeHostsMetadata: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.HostListResponse {
        try await self.contract.v1.hosts.list(
            DatadogContracts14.V1.Hosts.Request.ListQuery(
                filter: filter,
                sortField: sortField,
                sortDir: sortDir,
                start: start,
                count: count,
                from: from,
                includeMutedHostsData: includeMutedHostsData,
                includeHostsMetadata: includeHostsMetadata
            )
        )
    }
}
