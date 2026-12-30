public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall.Team {
    public struct OnCall: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.OnCall.Team {
    public var onCall: Datadog.Path.V2.OnCall.Team.OnCall { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.OnCall.Team.OnCall {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.TeamOnCallResponders {
        try await self.contract.v2.onCall.teams.onCall.get(teamId: self.teamId, DatadogContracts15.V2.OnCall.Teams.OnCall.Request.GetQuery(include: include))
    }
}
