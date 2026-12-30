public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_19

extension Datadog.Path.V2.Rum.Config.TeamsOwnership {
    public struct Mapping: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership {
    public func mapping(_ id: String) -> Datadog.Path.V2.Rum.Config.TeamsOwnership.Mapping { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership.Mapping {
    public func get() async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingResponse { try await self.contract.v2.rum.config.teamsOwnership.mappings.get(id: self.id) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.config.teamsOwnership.mappings.delete(id: self.id) }
}
