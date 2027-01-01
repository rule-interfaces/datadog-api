import Datadog_Contracts_3
public import Datadog_Types

extension Datadog.Path.V2.ErrorTracking.Issue {
    public struct Team: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
        package let teamId: String
    }
}

extension Datadog.Path.V2.ErrorTracking.Issue {
    public func team(_ teamId: String) -> Datadog.Path.V2.ErrorTracking.Issue.Team { .init(contract: contract, issueId: issueId, teamId: teamId) }
}

extension Datadog.Path.V2.ErrorTracking.Issue.Team {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.errorTracking.issues.teamOwners.delete(issueId: self.issueId, teamId: self.teamId) }
}
