import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_21
public import Form

extension Datadog.Path.V2.ErrorTracking.Issue.Impact {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.ErrorTracking.Issue.Impact {
    public var accounts: Datadog.Path.V2.ErrorTracking.Issue.Impact.Accounts { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue.Impact.Accounts {
    public func get(
        filterFrom: Int64,
        filterTo: Int64,
        filterQuery: String? = nil,
        filterSegmentIds: Datadog.Joined<String>? = nil,
        filterSegmentNames: Datadog.Joined<String>? = nil,
        filterSegmentOnly: Bool? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.IssueImpactedAccountsResponse {
        try await self.contract.v2.errorTracking.issues.impact.accounts.get(
            issueId: self.issueId,
            DatadogContracts7.V2.ErrorTracking.Issues.Impact.Accounts.Request.GetQuery(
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
