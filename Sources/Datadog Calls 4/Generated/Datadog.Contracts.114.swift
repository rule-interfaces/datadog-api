public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20
public import Datadog_Types_21

extension Datadog.Path.V2.Security.Findings.NotificationRules {
    public struct Preview: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings.NotificationRules {
    public var preview: Datadog.Path.V2.Security.Findings.NotificationRules.Preview { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.NotificationRules.Preview {
    public func callAsFunction(data: Datadog.PreviewFindingNotificationRuleData) async throws(Datadog.Failure) -> Datadog.FindingNotificationPreviewResponse {
        try await self.contract.v2.security.findings.notificationRules.preview(DatadogContracts1.V2.Security.Findings.NotificationRules.Preview.RequestValues.CallAsFunction(data: data))
    }
}
