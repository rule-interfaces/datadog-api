public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.TeamStep {
    public struct NotificationRules: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public var notificationRules: Datadog.Path.V2.TeamStep.NotificationRules { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.TeamStep.NotificationRules {
    public func list() async throws(Datadog.Failure) -> Datadog.TeamNotificationRulesResponse { try await self.contract.v2.team.notificationRules.list(teamId: self.teamId) }

    public func create(data: Datadog.TeamNotificationRule) async throws(Datadog.Failure) -> Datadog.TeamNotificationRuleResponse {
        try await self.contract.v2.team.notificationRules.create(teamId: self.teamId, DatadogContracts20.V2.Team.NotificationRules.Request.Create(data: data))
    }
}
