import Datadog_Contracts_2
public import Datadog_Types

extension Datadog.Path.V2.Cloudinventoryservice {
    public struct Syncconfig: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Cloudinventoryservice {
    public func syncconfig(_ id: String) -> Datadog.Path.V2.Cloudinventoryservice.Syncconfig { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Cloudinventoryservice.Syncconfig {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cloudinventoryservice.syncconfigs.delete(id: self.id) }
}
