public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Powerpack: Sendable {
        package let contract: DatadogContracts.API
        package let powerpackId: String
    }
}

extension Datadog.Path.V2 {
    public func powerpack(_ powerpackId: String) -> Datadog.Path.V2.Powerpack { .init(contract: contract, powerpackId: powerpackId) }
}

extension Datadog.Path.V2.Powerpack {
    public func get() async throws(Datadog.Failure) -> Datadog.PowerpackResponse { try await self.contract.v2.powerpacks.get(powerpackId: self.powerpackId) }

    public func update(data: Datadog.PowerpackData? = nil) async throws(Datadog.Failure) -> Datadog.PowerpackResponse {
        try await self.contract.v2.powerpacks.update(powerpackId: self.powerpackId, DatadogContracts16.V2.Powerpacks.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.powerpacks.delete(powerpackId: self.powerpackId) }
}
