public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Vulnerabilities {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Security.Vulnerabilities {
    public func notificationRule(_ id: String) -> Datadog.Path.V2.Security.Vulnerabilities.NotificationRule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Security.Vulnerabilities.NotificationRule {
    public func get() async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse { try await self.contract.v2.security.vulnerabilities.notificationRules.get(id: self.id) }

    public func update(data: Datadog.PatchNotificationRuleParametersData? = nil) async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse {
        try await self.contract.v2.security.vulnerabilities.notificationRules.update(id: self.id, DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.security.vulnerabilities.notificationRules.delete(id: self.id) }
}
