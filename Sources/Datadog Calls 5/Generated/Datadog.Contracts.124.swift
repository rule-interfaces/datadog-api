public import Datadog_Calls_1
public import Datadog_Contracts_20
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Team: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var team: Datadog.Path.V2.Team { .init(contract: contract) }
}

extension Datadog.Path.V2.Team {
    public func list(
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil,
        sort: String? = nil,
        include: [DatadogContracts20.V2.Team.Request.ListQuery.Include]? = nil,
        filterKeyword: String? = nil,
        filterMe: Bool? = nil,
        fieldsTeam: Datadog.Joined<DatadogContracts20.V2.Team.Request.ListQuery.FieldsTeam>? = nil
    ) async throws(Datadog.Failure) -> Datadog.TeamsResponse {
        try await self.contract.v2.team.list(
            DatadogContracts20.V2.Team.Request.ListQuery(
                pageNumber: pageNumber,
                pageSize: pageSize,
                sort: sort,
                include: include,
                filterKeyword: filterKeyword,
                filterMe: filterMe,
                fieldsTeam: fieldsTeam
            )
        )
    }

    public func create(data: Datadog.TeamCreate) async throws(Datadog.Failure) -> Datadog.TeamResponse {
        try await self.contract.v2.team.create(DatadogContracts20.V2.Team.Request.Create(data: data))
    }
}
