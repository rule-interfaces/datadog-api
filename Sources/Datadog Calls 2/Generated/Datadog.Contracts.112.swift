public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func notificationRule(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.NotificationRule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Incidents.Config.NotificationRule {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRule {
        try await self.contract.v2.incidents.config.notificationRules.get(id: self.id, DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.GetQuery(include: include))
    }

    public func replace(data: Datadog.IncidentNotificationRuleUpdateData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRule {
        try await self.contract.v2.incidents.config.notificationRules.replace(
            id: self.id,
            DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.ReplaceQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.Replace(data: data)
        )
    }

    public func delete(include: String? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.incidents.config.notificationRules.delete(id: self.id, DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.DeleteQuery(include: include))
    }
}
