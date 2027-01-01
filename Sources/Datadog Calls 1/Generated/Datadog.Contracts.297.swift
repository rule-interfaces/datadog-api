import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_4

extension Datadog.Path.V2.ErrorTracking.Issue {
    public struct TeamOwners: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.ErrorTracking.Issue {
    public var teamOwners: Datadog.Path.V2.ErrorTracking.Issue.TeamOwners { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue.TeamOwners {
    public func create(data: Datadog.IssueAddTeamOwnerRequestData) async throws(Datadog.Failure) -> Datadog.IssueResponse {
        try await self.contract.v2.errorTracking.issues.teamOwners.create(issueId: self.issueId, DatadogContracts3.V2.ErrorTracking.Issues.TeamOwners.Request.Create(data: data))
    }
}
