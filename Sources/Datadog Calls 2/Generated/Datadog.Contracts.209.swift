public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_17
public import Datadog_Types_24

extension Datadog.Path.V2.Integration.Jira {
    public struct IssueTemplates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Jira {
    public var issueTemplates: Datadog.Path.V2.Integration.Jira.IssueTemplates { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Jira.IssueTemplates {
    public func list() async throws(Datadog.Failure) -> Datadog.JiraIssueTemplatesResponse { try await self.contract.v2.integration.jira.issueTemplates.list() }

    public func create(data: Datadog.JiraIssueTemplateCreateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.JiraIssueTemplateResponse {
        try await self.contract.v2.integration.jira.issueTemplates.create(DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request.Create(data: data))
    }
}
