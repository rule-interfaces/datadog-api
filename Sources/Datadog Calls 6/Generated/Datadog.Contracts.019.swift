public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2.Entity.Mapping {
    public struct Connections: Sendable {
        package let contract: DatadogContracts.API
        package let entity: String
    }
}

extension Datadog.Path.V2.Entity.Mapping {
    public var connections: Datadog.Path.V2.Entity.Mapping.Connections { .init(contract: contract, entity: entity) }
}

extension Datadog.Path.V2.Entity.Mapping.Connections {
    public func list() async throws(Datadog.Failure) -> Datadog.ListConnectionsResponse { try await self.contract.v2.productAnalytics.mapping.connections.list(entity: self.entity) }
}
