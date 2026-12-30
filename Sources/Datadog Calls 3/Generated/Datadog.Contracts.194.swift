public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2.OnCall.Team {
    public struct RoutingRules: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.OnCall.Team {
    public var routingRules: Datadog.Path.V2.OnCall.Team.RoutingRules { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.OnCall.Team.RoutingRules {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.TeamRoutingRules {
        try await self.contract.v2.onCall.teams.routingRules.get(teamId: self.teamId, DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.GetQuery(include: include))
    }

    public func update(include: String? = nil, data: Datadog.TeamRoutingRulesRequestData? = nil) async throws(Datadog.Failure) -> Datadog.TeamRoutingRules {
        try await self.contract.v2.onCall.teams.routingRules.update(
            teamId: self.teamId,
            DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.UpdateQuery(include: include),
            DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.Update(data: data)
        )
    }
}
