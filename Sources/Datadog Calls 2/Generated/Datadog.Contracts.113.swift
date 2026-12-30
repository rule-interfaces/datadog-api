public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_12
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct NotificationTemplate: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func notificationTemplate(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.NotificationTemplate { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Incidents.Config.NotificationTemplate {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplate {
        try await self.contract.v2.incidents.config.notificationTemplates.get(id: self.id, DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.IncidentNotificationTemplateUpdateData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplate {
        try await self.contract.v2.incidents.config.notificationTemplates.update(
            id: self.id,
            DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.UpdateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.Update(data: data)
        )
    }

    public func delete(include: String? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.incidents.config.notificationTemplates.delete(id: self.id, DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.DeleteQuery(include: include))
    }
}
