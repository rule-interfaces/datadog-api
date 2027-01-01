public import Datadog_Calls_1
public import Datadog_Contracts_13
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Team {
    public struct Sync: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Team {
    public var sync: Datadog.Path.V2.Team.Sync { .init(contract: contract) }
}

extension Datadog.Path.V2.Team.Sync {
    public func list(filterSource: DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery.FilterSource) async throws(Datadog.Failure) -> Datadog.TeamSyncResponse {
        try await self.contract.v2.team.sync.list(DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery(filterSource: filterSource))
    }

    public func callAsFunction(data: Datadog.TeamSyncData) async throws(Datadog.Failure) {
        _ = try await self.contract.v2.team.sync(DatadogContracts13.V2.Team.Sync.RequestValues.CallAsFunction(data: data))
    }

    public func reply(data: Datadog.TeamSyncData) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.team.sync(DatadogContracts13.V2.Team.Sync.RequestValues.CallAsFunction(data: data))
    }
}
