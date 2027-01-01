import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2.Catalog.Entity {
    public struct Preview: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Catalog.Entity {
    public var preview: Datadog.Path.V2.Catalog.Entity.Preview { .init(contract: contract) }
}

extension Datadog.Path.V2.Catalog.Entity.Preview {
    public func callAsFunction() async throws(Datadog.Failure) -> Datadog.EntityResponseArray { try await self.contract.v2.catalog.entity.preview() }
}
