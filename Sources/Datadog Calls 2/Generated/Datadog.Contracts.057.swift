public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Governance {
    public struct NotificationSettings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance {
    public var notificationSettings: Datadog.Path.V2.Governance.NotificationSettings { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance.NotificationSettings {
    public func get() async throws(Datadog.Failure) -> Datadog.GovernanceNotificationSettingsResponse { try await self.contract.v2.governance.notificationSettings.get() }

    public func update(data: Datadog.GovernanceNotificationSettingsUpdateData) async throws(Datadog.Failure) -> Datadog.GovernanceNotificationSettingsResponse {
        try await self.contract.v2.governance.notificationSettings.update(DatadogContracts9.V2.Governance.NotificationSettings.Request.Update(data: data))
    }
}
