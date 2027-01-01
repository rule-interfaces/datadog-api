import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_4

extension Datadog.Path.V2.ErrorTracking.Issue {
    public struct Assignee: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.ErrorTracking.Issue {
    public var assignee: Datadog.Path.V2.ErrorTracking.Issue.Assignee { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue.Assignee {
    public func replace(data: Datadog.IssueUpdateAssigneeRequestData) async throws(Datadog.Failure) -> Datadog.IssueResponse {
        try await self.contract.v2.errorTracking.issues.assignee.replace(issueId: self.issueId, DatadogContracts3.V2.ErrorTracking.Issues.Assignee.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.errorTracking.issues.assignee.delete(issueId: self.issueId) }
}
