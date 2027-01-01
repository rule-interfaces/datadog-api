public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.TeamStep {
    public struct Links: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public var links: Datadog.Path.V2.TeamStep.Links { .init(contract: contract, teamId: teamId) }
}

extension Datadog.Path.V2.TeamStep.Links {
    public func list() async throws(Datadog.Failure) -> Datadog.TeamLinksResponse { try await self.contract.v2.team.links.list(teamId: self.teamId) }

    public func create(data: Datadog.TeamLinkCreate) async throws(Datadog.Failure) -> Datadog.TeamLinkResponse {
        try await self.contract.v2.team.links.create(teamId: self.teamId, DatadogContracts13.V2.Team.Links.Request.Create(data: data))
    }
}
