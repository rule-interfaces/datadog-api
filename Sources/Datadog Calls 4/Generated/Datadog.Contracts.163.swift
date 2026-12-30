public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_16
public import Datadog_Types_21

extension Datadog.Path.V2.SecurityMonitoring.Configuration.NotificationRules {
    public struct SendNotificationPreview: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.NotificationRules {
    public var sendNotificationPreview: Datadog.Path.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview {
    public func callAsFunction(data: Datadog.CreateNotificationRuleParametersData? = nil) async throws(Datadog.Failure) -> Datadog.NotificationRulePreviewResponse {
        try await self.contract.v2.securityMonitoring.configuration.notificationRules.sendNotificationPreview(
            DatadogContracts2.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.RequestValues.CallAsFunction(data: data)
        )
    }
}
