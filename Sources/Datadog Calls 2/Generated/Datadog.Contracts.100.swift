public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct NotificationTemplates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var notificationTemplates: Datadog.Path.V2.Incidents.Config.NotificationTemplates { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.NotificationTemplates {
    public func list(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplateArray {
        try await self.contract.v2.incidents.config.notificationTemplates.list(
            DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.ListQuery(filterIncidentType: filterIncidentType, include: include)
        )
    }

    public func create(data: Datadog.IncidentNotificationTemplateCreateData) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplate {
        try await self.contract.v2.incidents.config.notificationTemplates.create(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.Create(data: data))
    }
}
