public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Findings {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var notificationRules: Datadog.Path.V2.Security.Findings.NotificationRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.NotificationRules {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleListResponse {
        try await self.contract.v2.security.findings.notificationRules.list(DatadogContracts1.V2.Security.Findings.NotificationRules.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber))
    }

    public func create(data: Datadog.CreateFindingNotificationRuleData) async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleResponse {
        try await self.contract.v2.security.findings.notificationRules.create(DatadogContracts1.V2.Security.Findings.NotificationRules.Request.Create(data: data))
    }
}
