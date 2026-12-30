public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.Incidents.Config {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var notificationRules: Datadog.Path.V2.Incidents.Config.NotificationRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.NotificationRules {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRuleArray {
        try await self.contract.v2.incidents.config.notificationRules.list(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.ListQuery(include: include))
    }

    public func create(data: Datadog.IncidentNotificationRuleCreateData) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRule {
        try await self.contract.v2.incidents.config.notificationRules.create(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.Create(data: data))
    }
}
