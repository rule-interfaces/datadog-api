public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.OnCall.User {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
        package let ruleId: String
    }
}

extension Datadog.Path.V2.OnCall.User {
    public func notificationRule(_ ruleId: String) -> Datadog.Path.V2.OnCall.User.NotificationRule { .init(contract: contract, userId: userId, ruleId: ruleId) }
}

extension Datadog.Path.V2.OnCall.User.NotificationRule {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.OnCallNotificationRule {
        try await self.contract.v2.onCall.users.notificationRules.get(userId: self.userId, ruleId: self.ruleId, DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.UpdateOnCallNotificationRuleRequestData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.OnCallNotificationRule {
        try await self.contract.v2.onCall.users.notificationRules.update(
            userId: self.userId,
            ruleId: self.ruleId,
            DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.UpdateQuery(include: include),
            DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.onCall.users.notificationRules.delete(userId: self.userId, ruleId: self.ruleId) }
}
