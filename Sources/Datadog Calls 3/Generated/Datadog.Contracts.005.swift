public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_15
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Config.TeamsOwnership {
    public struct Mappings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership {
    public var mappings: Datadog.Path.V2.Rum.Config.TeamsOwnership.Mappings { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership.Mappings {
    public func list(
        filterViewName: [String]? = nil,
        filterTeamHandle: [String]? = nil,
        filterApplicationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        filterService: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingsResponse {
        try await self.contract.v2.rum.config.teamsOwnership.mappings.list(
            DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Request.ListQuery(
                filterViewName: filterViewName,
                filterTeamHandle: filterTeamHandle,
                filterApplicationId: filterApplicationId,
                filterService: filterService
            )
        )
    }

    public func create(data: Datadog.TeamsOwnershipMappingCreateData) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingResponse {
        try await self.contract.v2.rum.config.teamsOwnership.mappings.create(DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings.Request.Create(data: data))
    }
}
