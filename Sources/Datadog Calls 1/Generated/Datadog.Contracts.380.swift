import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Governance.DetectionType {
    public struct NotificationSettings: Sendable {
        package let contract: DatadogContracts.API
        package let detectionType: String
    }
}

extension Datadog.Path.V2.Governance.DetectionType {
    public var notificationSettings: Datadog.Path.V2.Governance.DetectionType.NotificationSettings { .init(contract: contract, detectionType: detectionType) }
}

extension Datadog.Path.V2.Governance.DetectionType.NotificationSettings {
    public func get() async throws(Datadog.Failure) -> Datadog.ControlNotificationSettingsResponse {
        try await self.contract.v2.governance.control.notificationSettings.get(detectionType: self.detectionType)
    }

    public func update(data: Datadog.ControlNotificationSettingsUpdateData) async throws(Datadog.Failure) -> Datadog.ControlNotificationSettingsResponse {
        try await self.contract.v2.governance.control.notificationSettings.update(
            detectionType: self.detectionType,
            DatadogContracts4.V2.Governance.Control.NotificationSettings.Request.Update(data: data)
        )
    }
}
