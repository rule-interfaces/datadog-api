public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_12
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Integration.Jira {
    public struct IssueTemplate: Sendable {
        package let contract: DatadogContracts.API
        package let issueTemplateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Integration.Jira {
    public func issueTemplate(_ issueTemplateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Integration.Jira.IssueTemplate {
        .init(contract: contract, issueTemplateId: issueTemplateId)
    }
}

extension Datadog.Path.V2.Integration.Jira.IssueTemplate {
    public func get() async throws(Datadog.Failure) -> Datadog.JiraIssueTemplateResponse { try await self.contract.v2.integration.jira.issueTemplates.get(issueTemplateId: self.issueTemplateId) }

    public func update(data: Datadog.JiraIssueTemplateUpdateRequestData) async throws(Datadog.Failure) -> Datadog.JiraIssueTemplateResponse {
        try await self.contract.v2.integration.jira.issueTemplates.update(issueTemplateId: self.issueTemplateId, DatadogContracts12.V2.Integration.Jira.IssueTemplates.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.jira.issueTemplates.delete(issueTemplateId: self.issueTemplateId) }
}
