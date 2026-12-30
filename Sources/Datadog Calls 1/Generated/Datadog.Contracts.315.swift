import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2.ErrorTracking.Issue {
    public struct Impact: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.ErrorTracking.Issue {
    public var impact: Datadog.Path.V2.ErrorTracking.Issue.Impact { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue.Impact {
    public func get(filterFrom: Int64, filterTo: Int64) async throws(Datadog.Failure) -> Datadog.IssueImpactResponse {
        try await self.contract.v2.errorTracking.issues.impact.get(issueId: self.issueId, DatadogContracts7.V2.ErrorTracking.Issues.Impact.Request.GetQuery(filterFrom: filterFrom, filterTo: filterTo))
    }
}
