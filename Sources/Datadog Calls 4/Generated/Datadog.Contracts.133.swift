public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Signals {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Security.Signals {
    public func notificationRule(_ id: String) -> Datadog.Path.V2.Security.Signals.NotificationRule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Security.Signals.NotificationRule {
    public func get() async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse { try await self.contract.v2.security.signals.notificationRules.get(id: self.id) }

    public func update(data: Datadog.PatchNotificationRuleParametersData? = nil) async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse {
        try await self.contract.v2.security.signals.notificationRules.update(id: self.id, DatadogContracts1.V2.Security.Signals.NotificationRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.signals.notificationRules.delete(id: self.id) }
}
