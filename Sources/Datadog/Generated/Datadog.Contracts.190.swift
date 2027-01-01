public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.TeamStep {
    public struct Link: Sendable {
        package let contract: DatadogContracts.API
        package let teamId: String
        package let linkId: String
    }
}

extension Datadog.Path.V2.TeamStep {
    public func link(_ linkId: String) -> Datadog.Path.V2.TeamStep.Link { .init(contract: contract, teamId: teamId, linkId: linkId) }
}

extension Datadog.Path.V2.TeamStep.Link {
    public func get() async throws(Datadog.Failure) -> Datadog.TeamLinkResponse { try await self.contract.v2.team.links.get(teamId: self.teamId, linkId: self.linkId) }

    public func update(data: Datadog.TeamLinkCreate) async throws(Datadog.Failure) -> Datadog.TeamLinkResponse {
        try await self.contract.v2.team.links.update(teamId: self.teamId, linkId: self.linkId, DatadogContracts13.V2.Team.Links.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.team.links.delete(teamId: self.teamId, linkId: self.linkId) }
}
