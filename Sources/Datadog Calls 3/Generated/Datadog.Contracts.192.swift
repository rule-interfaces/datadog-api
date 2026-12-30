public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18

extension Datadog.Path.V2.OnCall {
    public struct Team: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.OnCall {
    public func team(_ teamId: String) -> Datadog.Path.V2.OnCall.Team { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.OnCall.Team {
    public func get() async throws(Datadog.Failure) -> Datadog.OnCallTeamResponse { try await self.contract.v2.onCall.teams.get(teamId: self.teamId) }
}
