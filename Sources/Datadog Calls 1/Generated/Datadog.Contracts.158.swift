import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Containers: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var containers: Datadog.Path.V2.Containers { .init(contract: contract) }
}

extension Datadog.Path.V2.Containers {
    public func list(
        filterTags: String? = nil,
        groupBy: String? = nil,
        sort: String? = nil,
        pageSize: Int32? = nil,
        pageCursor: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ContainersResponse {
        try await self.contract.v2.containers.list(DatadogContracts6.V2.Containers.Request.ListQuery(filterTags: filterTags, groupBy: groupBy, sort: sort, pageSize: pageSize, pageCursor: pageCursor))
    }
}
