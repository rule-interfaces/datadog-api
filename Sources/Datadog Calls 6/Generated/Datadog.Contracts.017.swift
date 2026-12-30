public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_19
public import Datadog_Types_20

extension Datadog.Path.V2.Entity.Mapping {
    public struct Connection: Sendable {
        package let contract: DatadogContracts.API
        package let entity: String
    }
}

extension Datadog.Path.V2.Entity.Mapping {
    public var connection: Datadog.Path.V2.Entity.Mapping.Connection { .init(contract: contract, entity: entity) }
}

extension Datadog.Path.V2.Entity.Mapping.Connection {
    public func create(data: Datadog.CreateConnectionRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.productAnalytics.mapping.connection.create(entity: self.entity, DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request.Create(data: data))
    }

    public func update(data: Datadog.UpdateConnectionRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.productAnalytics.mapping.connection.update(entity: self.entity, DatadogContracts16.V2.ProductAnalytics.Mapping.Connection.Request.Update(data: data))
    }
}
