public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15

extension Datadog.Path.V2.TeamStep {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
        package let userId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public func user(_ userId: String) -> Datadog.Path.V2.TeamStep.User { .init(contract: contract, teamId: teamId, userId: userId) }
}

extension Datadog.Path.V2.TeamStep.User {
    public func update(data: Datadog.UserTeamUpdate) async throws(Datadog.Failure) -> Datadog.UserTeamResponse {
        try await self.contract.v2.team.memberships.update(teamId: self.teamId, userId: self.userId, DatadogContracts13.V2.Team.Memberships.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.team.memberships.delete(teamId: self.teamId, userId: self.userId) }
}
