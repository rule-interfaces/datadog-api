public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_16
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Signals {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Signals {
    public var notificationRules: Datadog.Path.V2.Security.Signals.NotificationRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Signals.NotificationRules {
    public func get() async throws(Datadog.Failure) -> Datadog.NotificationRulesListResponse { try await self.contract.v2.security.signals.notificationRules.get() }

    public func create(data: Datadog.CreateNotificationRuleParametersData? = nil) async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse {
        try await self.contract.v2.security.signals.notificationRules.create(DatadogContracts1.V2.Security.Signals.NotificationRules.Request.Create(data: data))
    }
}
