public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.TeamStep {
    public struct NotificationRule: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
        package let ruleId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public func notificationRule(_ ruleId: String) -> Datadog.Path.V2.TeamStep.NotificationRule { .init(contract: contract, teamId: teamId, ruleId: ruleId) }
}

extension Datadog.Path.V2.TeamStep.NotificationRule {
    public func get() async throws(Datadog.Failure) -> Datadog.TeamNotificationRuleResponse { try await self.contract.v2.team.notificationRules.get(teamId: self.teamId, ruleId: self.ruleId) }

    public func update(data: Datadog.TeamNotificationRule) async throws(Datadog.Failure) -> Datadog.TeamNotificationRuleResponse {
        try await self.contract.v2.team.notificationRules.update(teamId: self.teamId, ruleId: self.ruleId, DatadogContracts20.V2.Team.NotificationRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.team.notificationRules.delete(teamId: self.teamId, ruleId: self.ruleId) }
}
