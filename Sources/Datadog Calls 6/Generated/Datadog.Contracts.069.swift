public import Datadog_Calls_1
public import Datadog_Contracts_20
public import Datadog_Types_24
public import Datadog_Types_5

extension Datadog.Path.V2.TeamStep {
    public struct MemberTeams: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public var memberTeams: Datadog.Path.V2.TeamStep.MemberTeams { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.TeamStep.MemberTeams {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        fieldsTeam: Datadog.Joined<DatadogContracts20.V2.Team.MemberTeams.Request.ListQuery.FieldsTeam>? = nil
    ) async throws(Datadog.Failure) -> Datadog.TeamsResponse {
        try await self.contract.v2.team.memberTeams.list(
            teamId: self.teamId,
            DatadogContracts20.V2.Team.MemberTeams.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, fieldsTeam: fieldsTeam)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(data: Datadog.MemberTeam) async throws(Datadog.Failure) {
        try await self.contract.v2.team.memberTeams.create(teamId: self.teamId, DatadogContracts20.V2.Team.MemberTeams.Request.Create(data: data))
    }
}
