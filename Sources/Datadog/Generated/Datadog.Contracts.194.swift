public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.TeamStep {
    public struct MemberTeam: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
        package let memberTeamId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public func memberTeam(_ memberTeamId: String) -> Datadog.Path.V2.TeamStep.MemberTeam { .init(contract: contract, teamId: teamId, memberTeamId: memberTeamId) }
}

extension Datadog.Path.V2.TeamStep.MemberTeam {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.team.memberTeams.delete(teamId: self.teamId, memberTeamId: self.memberTeamId) }
}
