public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19

extension Datadog.Path.V2.TeamStep {
    public struct PermissionSettings: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public var permissionSettings: Datadog.Path.V2.TeamStep.PermissionSettings { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.TeamStep.PermissionSettings {
    public func list() async throws(Datadog.Failure) -> Datadog.TeamPermissionSettingsResponse { try await self.contract.v2.team.permissionSettings.list(teamId: self.teamId) }
}
