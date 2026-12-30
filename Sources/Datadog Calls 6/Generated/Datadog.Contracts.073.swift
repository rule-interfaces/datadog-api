public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.TeamStep {
    public struct Action: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
        package let action: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public func action(_ action: String) -> Datadog.Path.V2.TeamStep.Action { .init(contract: contract, teamId: teamId, action: action) }
}

extension Datadog.Path.V2.TeamStep.Action {
    public func update(data: Datadog.TeamPermissionSettingUpdate) async throws(Datadog.Failure) -> Datadog.TeamPermissionSettingResponse {
        try await self.contract.v2.team.permissionSettings.update(teamId: self.teamId, action: self.action, DatadogContracts20.V2.Team.PermissionSettings.Request.Update(data: data))
    }
}
