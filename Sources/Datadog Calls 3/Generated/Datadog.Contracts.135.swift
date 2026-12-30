public import Datadog_Calls_1
public import Datadog_Contracts_15
public import Datadog_Types_21

extension Datadog.Path.V2.ModelLabApi {
    public struct Runs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public var runs: Datadog.Path.V2.ModelLabApi.Runs { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelLabApi.Runs {
    public func list(
        filterId: String? = nil,
        filter: String? = nil,
        filterOwnerId: String? = nil,
        filterStatus: DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery.FilterStatus? = nil,
        filterProjectId: Int64? = nil,
        filterTags: String? = nil,
        filterParams: String? = nil,
        filterParentRunId: String? = nil,
        pinnedFirst: Bool? = nil,
        includePinned: Bool? = nil,
        includeDescendantMatches: Bool? = nil,
        sort: String? = nil,
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.ModelLabRunsResponse {
        try await self.contract.v2.modelLabApi.runs.list(
            DatadogContracts15.V2.ModelLabApi.Runs.Request.ListQuery(
                filterId: filterId,
                filter: filter,
                filterOwnerId: filterOwnerId,
                filterStatus: filterStatus,
                filterProjectId: filterProjectId,
                filterTags: filterTags,
                filterParams: filterParams,
                filterParentRunId: filterParentRunId,
                pinnedFirst: pinnedFirst,
                includePinned: includePinned,
                includeDescendantMatches: includeDescendantMatches,
                sort: sort,
                pageSize: pageSize,
                pageNumber: pageNumber
            )
        )
    }
}
