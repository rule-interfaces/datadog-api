public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
        package let notificationRuleId: String
    }
}

extension Datadog.Path.V2.Security.Findings {
    public func notificationRule(_ notificationRuleId: String) -> Datadog.Path.V2.Security.Findings.NotificationRule { .init(contract: contract, notificationRuleId: notificationRuleId) }
}

extension Datadog.Path.V2.Security.Findings.NotificationRule {
    public func get() async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleResponse {
        try await self.contract.v2.security.findings.notificationRules.get(notificationRuleId: self.notificationRuleId)
    }

    public func replace(data: Datadog.UpdateFindingNotificationRuleData) async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleResponse {
        try await self.contract.v2.security.findings.notificationRules.replace(
            notificationRuleId: self.notificationRuleId,
            DatadogContracts1.V2.Security.Findings.NotificationRules.Request.Replace(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.findings.notificationRules.delete(notificationRuleId: self.notificationRuleId) }
}
