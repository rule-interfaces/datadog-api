public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Rum.Config.TeamsOwnership.Mappings {
    public struct Operations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership.Mappings {
    public var operations: Datadog.Path.V2.Rum.Config.TeamsOwnership.Mappings.Operations { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Config.TeamsOwnership.Mappings.Operations {
    public func create(atomicOperations: [Datadog.TeamsOwnershipMappingBatchOperation]) async throws(Datadog.Failure) -> Datadog.TeamsOwnershipMappingBatchResponse {
        try await self.contract.v2.rum.config.teamsOwnership.mappings.operations.create(
            DatadogContracts18.V2.Rum.Config.TeamsOwnership.Mappings.Operations.Request.Create(atomicOperations: atomicOperations)
        )
    }
}
