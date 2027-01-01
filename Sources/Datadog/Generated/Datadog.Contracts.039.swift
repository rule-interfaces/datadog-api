public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_12

extension Datadog.Path.V2.Case.Relationships {
    public struct JiraIssues: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case.Relationships {
    public var jiraIssues: Datadog.Path.V2.Case.Relationships.JiraIssues { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Relationships.JiraIssues {
    public func create(data: Datadog.JiraIssueCreateData) async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.relationships.jiraIssues.create(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Request.Create(data: data))
    }

    public func update(data: Datadog.JiraIssueLinkData) async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.relationships.jiraIssues.update(caseId: self.caseId, DatadogContracts1.V2.CasesValue.Relationships.JiraIssues.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.relationships.jiraIssues.delete(caseId: self.caseId) }
}
