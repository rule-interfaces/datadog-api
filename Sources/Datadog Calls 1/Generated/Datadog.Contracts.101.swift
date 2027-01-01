import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Cases.Project {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
        package let projectId: String
        package let notificationRuleId: String
    }
}

extension Datadog.Path.V2.Cases.Project {
    public func notificationRule(_ notificationRuleId: String) -> Datadog.Path.V2.Cases.Project.NotificationRule {
        .init(contract: contract, projectId: projectId, notificationRuleId: notificationRuleId)
    }
}

extension Datadog.Path.V2.Cases.Project.NotificationRule {
    public func update(data: Datadog.CaseNotificationRuleUpdate) async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.projects.notificationRules.update(
            projectId: self.projectId,
            notificationRuleId: self.notificationRuleId,
            DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) {
        try await self.contract.v2.casesValue.projects.notificationRules.delete(projectId: self.projectId, notificationRuleId: self.notificationRuleId)
    }
}
