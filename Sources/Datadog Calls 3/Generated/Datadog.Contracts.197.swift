public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.OnCall.User {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.OnCall.User {
    public var notificationRules: Datadog.Path.V2.OnCall.User.NotificationRules { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.OnCall.User.NotificationRules {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.ListOnCallNotificationRulesResponse {
        try await self.contract.v2.onCall.users.notificationRules.list(userId: self.userId, DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.ListQuery(include: include))
    }

    public func create(data: Datadog.CreateOnCallNotificationRuleRequestData) async throws(Datadog.Failure) -> Datadog.OnCallNotificationRule {
        try await self.contract.v2.onCall.users.notificationRules.create(userId: self.userId, DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.Create(data: data))
    }
}
