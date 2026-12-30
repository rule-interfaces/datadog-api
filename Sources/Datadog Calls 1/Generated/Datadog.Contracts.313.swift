public import Datadog_Contracts_7
public import Datadog_Types_17

extension Datadog.Path.V2.ErrorTracking {
    public struct Issue: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.ErrorTracking {
    public func issue(_ issueId: String) -> Datadog.Path.V2.ErrorTracking.Issue { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue {
    public func get(
        include: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Issues.Request.GetQuery.Include>? = nil,
        filterSamplesBiases: Datadog.Joined<DatadogContracts7.V2.ErrorTracking.Issues.Request.GetQuery.FilterSamplesBiases>? = nil
    ) async throws(Datadog.Failure) -> Datadog.IssueResponse {
        try await self.contract.v2.errorTracking.issues.get(
            issueId: self.issueId,
            DatadogContracts7.V2.ErrorTracking.Issues.Request.GetQuery(include: include, filterSamplesBiases: filterSamplesBiases)
        )
    }

    public func snooze(data: Datadog.IssueSnoozeRequestData) async throws(Datadog.Failure) -> Datadog.IssueResponse {
        try await self.contract.v2.errorTracking.issues.snooze(issueId: self.issueId, DatadogContracts7.V2.ErrorTracking.Issues.Request.Snooze(data: data))
    }
}
