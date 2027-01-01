import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_22

extension Datadog.Path.V2.Agenthealth {
    public struct Issue: Sendable {
        package let contract: DatadogContracts.API
        package let issueId: String
    }
}

extension Datadog.Path.V2.Agenthealth {
    public func issue(_ issueId: String) -> Datadog.Path.V2.Agenthealth.Issue { .init(contract: contract, issueId: issueId) }
}

extension Datadog.Path.V2.Agenthealth.Issue {
    public func get() async throws(Datadog.Failure) -> Datadog.AgentHealthIssueResponse { try await self.contract.v2.agenthealth.issues.get(issueId: self.issueId) }
}
