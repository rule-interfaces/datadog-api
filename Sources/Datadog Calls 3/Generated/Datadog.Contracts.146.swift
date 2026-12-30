public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Monitor {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Monitor {
    public var notificationRule: Datadog.Path.V2.Monitor.NotificationRule { .init(contract: contract) }
}

extension Datadog.Path.V2.Monitor.NotificationRule {
    public func list(
        page: Int32? = nil,
        perPage: Int32? = nil,
        sort: String? = nil,
        filters: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleListResponse {
        try await self.contract.v2.monitor.notificationRule.list(
            DatadogContracts15.V2.Monitor.NotificationRule.Request.ListQuery(page: page, perPage: perPage, sort: sort, filters: filters, include: include)
        )
    }

    public func create(data: Datadog.MonitorNotificationRuleCreateRequestData) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleResponse {
        try await self.contract.v2.monitor.notificationRule.create(DatadogContracts15.V2.Monitor.NotificationRule.Request.Create(data: data))
    }
}
