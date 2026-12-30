public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Monitor {
    public struct NotificationRuleStep: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Monitor {
    public func notificationRule(_ ruleId: String) -> Datadog.Path.V2.Monitor.NotificationRuleStep { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Monitor.NotificationRuleStep {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleResponse {
        try await self.contract.v2.monitor.notificationRule.get(ruleId: self.ruleId, DatadogContracts15.V2.Monitor.NotificationRule.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.MonitorNotificationRuleUpdateRequestData) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleResponse {
        try await self.contract.v2.monitor.notificationRule.update(ruleId: self.ruleId, DatadogContracts15.V2.Monitor.NotificationRule.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.monitor.notificationRule.delete(ruleId: self.ruleId) }
}
