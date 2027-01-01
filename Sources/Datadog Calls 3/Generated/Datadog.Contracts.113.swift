public import Datadog_Calls_1
public import Datadog_Contracts_10
public import Datadog_Types_23

extension Datadog.Path.V2.Security {
    public struct RemediationGroups: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var remediationGroups: Datadog.Path.V2.Security.RemediationGroups { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.RemediationGroups {
    public func list(
        filterFindingType: [DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterFindingType]? = nil,
        filterQuery: String? = nil,
        filterStatus: [DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery.FilterStatus]? = nil,
        filterAssigneeId: [String]? = nil,
        sort: String? = nil,
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SearchRemediationGroupsResponse {
        try await self.contract.v2.security.remediationGroups.list(
            DatadogContracts10.V2.Security.RemediationGroups.Request.ListQuery(
                filterFindingType: filterFindingType,
                filterQuery: filterQuery,
                filterStatus: filterStatus,
                filterAssigneeId: filterAssigneeId,
                sort: sort,
                pageSize: pageSize,
                pageNumber: pageNumber,
                include: include
            )
        )
    }
}
