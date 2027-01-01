import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_21
public import Form

extension Datadog.Path.V2.ErrorTracking.Issue.Impact {
    public struct Users: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.ErrorTracking.Issue.Impact {
    public var users: Datadog.Path.V2.ErrorTracking.Issue.Impact.Users { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue.Impact.Users {
    public func get(
        filterFrom: Int64,
        filterTo: Int64,
        filterQuery: String? = nil,
        filterSegmentIds: Datadog.Joined<String>? = nil,
        filterSegmentNames: Datadog.Joined<String>? = nil,
        filterSegmentOnly: Bool? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.IssueImpactedUsersResponse {
        try await self.contract.v2.errorTracking.issues.impact.users.get(
            issueId: self.issueId,
            DatadogContracts3.V2.ErrorTracking.Issues.Impact.Users.Request.GetQuery(
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterQuery: filterQuery,
                filterSegmentIds: filterSegmentIds,
                filterSegmentNames: filterSegmentNames,
                filterSegmentOnly: filterSegmentOnly,
                pageSize: pageSize
            )
        )
    }
}
