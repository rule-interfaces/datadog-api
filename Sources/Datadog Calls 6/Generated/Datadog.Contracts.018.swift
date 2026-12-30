public import Datadog_Calls_1
import Datadog_Contracts_16

extension Datadog.Path.V2.Entity.Mapping.Connection {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let entity: String
        package let id: String
    }
}

extension Datadog.Path.V2.Entity.Mapping.Connection {
    public func callAsFunction(_ id: String) -> Datadog.Path.V2.Entity.Mapping.Connection.Item { .init(contract: contract, entity: entity, id: id) }
}

extension Datadog.Path.V2.Entity.Mapping.Connection.Item {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.productAnalytics.mapping.connection.delete(entity: self.entity, id: self.id) }
}
