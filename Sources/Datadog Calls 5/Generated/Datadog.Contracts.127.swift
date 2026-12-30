public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct TeamHierarchyLinks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var teamHierarchyLinks: Datadog.Path.V2.TeamHierarchyLinks { .init(contract: contract) }
}

extension Datadog.Path.V2.TeamHierarchyLinks {
    public func list(
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        filterParentTeam: String? = nil,
        filterSubTeam: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.TeamHierarchyLinksResponse {
        try await self.contract.v2.teamHierarchyLinks.list(
            DatadogContracts21.V2.TeamHierarchyLinks.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, filterParentTeam: filterParentTeam, filterSubTeam: filterSubTeam)
        )
    }

    public func create(data: Datadog.TeamHierarchyLinkCreate) async throws(Datadog.Failure) -> Datadog.TeamHierarchyLinkResponse {
        try await self.contract.v2.teamHierarchyLinks.create(DatadogContracts21.V2.TeamHierarchyLinks.Request.Create(data: data))
    }
}
