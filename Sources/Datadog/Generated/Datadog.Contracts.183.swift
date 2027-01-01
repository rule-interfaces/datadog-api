public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct TeamStep: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2 {
    public func team(_ teamId: String) -> Datadog.Path.V2.TeamStep { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.TeamStep {
    public func get() async throws(Datadog.Failure) -> Datadog.TeamResponse { try await self.contract.v2.team.get(teamId: self.teamId) }

    public func update(data: Datadog.TeamUpdate) async throws(Datadog.Failure) -> Datadog.TeamResponse {
        try await self.contract.v2.team.update(teamId: self.teamId, DatadogContracts13.V2.Team.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.team.delete(teamId: self.teamId) }
}
