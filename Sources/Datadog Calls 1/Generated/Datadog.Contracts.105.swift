import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22

extension Datadog.Path.V2.Cases.Project {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
    }
}

extension Datadog.Path.V2.Cases.Project {
    public var notificationRules: Datadog.Path.V2.Cases.Project.NotificationRules { .init(contract: contract, projectId: projectId) }
}

extension Datadog.Path.V2.Cases.Project.NotificationRules {
    public func list() async throws(Datadog.Failure) -> Datadog.CaseNotificationRulesResponse { try await self.contract.v2.casesValue.projects.notificationRules.list(projectId: self.projectId) }

    public func create(data: Datadog.CaseNotificationRuleCreate) async throws(Datadog.Failure) -> Datadog.CaseNotificationRuleResponse {
        try await self.contract.v2.casesValue.projects.notificationRules.create(projectId: self.projectId, DatadogContracts5.V2.CasesValue.Projects.NotificationRules.Request.Create(data: data))
    }
}
