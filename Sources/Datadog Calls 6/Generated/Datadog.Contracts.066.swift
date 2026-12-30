public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_22

extension Datadog.Path.V2.TeamStep {
    public struct Memberships: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public var memberships: Datadog.Path.V2.TeamStep.Memberships { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.TeamStep.Memberships {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filterKeyword: String? = nil) async throws(Datadog.Failure) -> Datadog.UserTeamsResponse {
        try await self.contract.v2.team.memberships.list(
            teamId: self.teamId,
            DatadogContracts20.V2.Team.Memberships.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filterKeyword: filterKeyword)
        )
    }

    public func create(data: Datadog.UserTeamCreate) async throws(Datadog.Failure) -> Datadog.UserTeamResponse {
        try await self.contract.v2.team.memberships.create(teamId: self.teamId, DatadogContracts20.V2.Team.Memberships.Request.Create(data: data))
    }
}
