import Datadog_Contracts_5
public import Datadog_Types

extension Datadog.Path.V2.Catalog {
    public struct KindStep: Sendable {
        package let contract: DatadogContracts.API
        package let kindId: String
    }
}

extension Datadog.Path.V2.Catalog {
    public func kind(_ kindId: String) -> Datadog.Path.V2.Catalog.KindStep { .init(contract: contract, kindId: kindId) }
}

extension Datadog.Path.V2.Catalog.KindStep {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.catalog.kind.delete(kindId: self.kindId) }
}
