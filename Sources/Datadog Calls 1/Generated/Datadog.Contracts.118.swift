import Datadog_Contracts_5
public import Datadog_Types

extension Datadog.Path.V2.Catalog {
    public struct EntityStep: Sendable {
        package let contract: DatadogContracts.API
        package let entityId: String
    }
}

extension Datadog.Path.V2.Catalog {
    public func entity(_ entityId: String) -> Datadog.Path.V2.Catalog.EntityStep { .init(contract: contract, entityId: entityId) }
}

extension Datadog.Path.V2.Catalog.EntityStep {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.catalog.entity.delete(entityId: self.entityId) }
}
