public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_21

extension Datadog.Path.V2.Entity {
    public struct Mapping: Sendable {
        package let contract: DatadogContracts.API
        package let entity: String
    }
}

extension Datadog.Path.V2.Entity {
    public var mapping: Datadog.Path.V2.Entity.Mapping { .init(contract: contract, entity: entity) }
}

extension Datadog.Path.V2.Entity.Mapping {
    public func get() async throws(Datadog.Failure) -> Datadog.GetMappingResponse { try await self.contract.v2.productAnalytics.mapping.get(entity: self.entity) }
}
