import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_12

extension Datadog.Path.V2.ErrorTracking.Issue {
    public struct State: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.ErrorTracking.Issue {
    public var state: Datadog.Path.V2.ErrorTracking.Issue.State { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue.State {
    public func replace(data: Datadog.IssueUpdateStateRequestData) async throws(Datadog.Failure) -> Datadog.IssueResponse {
        try await self.contract.v2.errorTracking.issues.state.replace(issueId: self.issueId, DatadogContracts7.V2.ErrorTracking.Issues.State.Request.Replace(data: data))
    }
}
