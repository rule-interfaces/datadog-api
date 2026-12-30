public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_8
public import Form

extension Datadog.Path.V2.Team {
    public struct Connections: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Team {
    public var connections: Datadog.Path.V2.Team.Connections { .init(contract: contract) }
}

extension Datadog.Path.V2.Team.Connections {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        filterSources: Datadog.Joined<String>? = nil,
        filterTeamIds: Datadog.Joined<String>? = nil,
        filterConnectedTeamIds: Datadog.Joined<String>? = nil,
        filterConnectionIds: Datadog.Joined<String>? = nil
    ) async throws(Datadog.Failure) -> Datadog.TeamConnectionsResponse {
        try await self.contract.v2.team.connections.list(
            DatadogContracts20.V2.Team.Connections.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                filterSources: filterSources,
                filterTeamIds: filterTeamIds,
                filterConnectedTeamIds: filterConnectedTeamIds,
                filterConnectionIds: filterConnectionIds
            )
        )
    }

    public func create(data: [Datadog.TeamConnectionCreateData]) async throws(Datadog.Failure) -> Datadog.TeamConnectionsResponse {
        try await self.contract.v2.team.connections.create(DatadogContracts20.V2.Team.Connections.Request.Create(data: data))
    }

    public func delete(data: [Datadog.TeamConnectionDeleteRequestDataItem]) async throws(Datadog.Failure) {
        try await self.contract.v2.team.connections.delete(DatadogContracts20.V2.Team.Connections.Request.Delete(data: data))
    }
}
