public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Config.TeamsOwnership {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership {
    public var rules: Datadog.Path.V2.Rum.Config.TeamsOwnership.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership.Rules {
    public func list(
        filterViewName: [String]? = nil,
        filterTeamHandle: [String]? = nil,
        filterApplicationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        filterService: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipRulesResponse {
        try await self.contract.v2.rum.config.teamsOwnership.rules.list(
            DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules.Request.ListQuery(
                filterViewName: filterViewName,
                filterTeamHandle: filterTeamHandle,
                filterApplicationId: filterApplicationId,
                filterService: filterService
            )
        )
    }
}
