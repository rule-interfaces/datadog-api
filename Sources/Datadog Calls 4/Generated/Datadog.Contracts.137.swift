public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_16
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Vulnerabilities {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Vulnerabilities {
    public var notificationRules: Datadog.Path.V2.Security.Vulnerabilities.NotificationRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Vulnerabilities.NotificationRules {
    public func get() async throws(Datadog.Failure) -> Datadog.NotificationRulesListResponse { try await self.contract.v2.security.vulnerabilities.notificationRules.get() }

    public func create(data: Datadog.CreateNotificationRuleParametersData? = nil) async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse {
        try await self.contract.v2.security.vulnerabilities.notificationRules.create(DatadogContracts1.V2.Security.Vulnerabilities.NotificationRules.Request.Create(data: data))
    }
}
