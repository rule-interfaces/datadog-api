public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings {
    public struct JiraIssues: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var jiraIssues: Datadog.Path.V2.Security.Findings.JiraIssues { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.JiraIssues {
    public func create(data: [Datadog.CreateJiraIssueRequestData]) async throws(Datadog.Failure) -> Datadog.FindingCaseResponseArray {
        try await self.contract.v2.security.findings.jiraIssues.create(DatadogContracts10.V2.Security.Findings.JiraIssues.Request.Create(data: data))
    }

    public func update(data: Datadog.AttachJiraIssueRequestData? = nil) async throws(Datadog.Failure) -> Datadog.FindingCaseResponse {
        try await self.contract.v2.security.findings.jiraIssues.update(DatadogContracts10.V2.Security.Findings.JiraIssues.Request.Update(data: data))
    }
}
