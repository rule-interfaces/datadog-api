public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct AuthnMapping: Sendable {
        package let contract: DatadogContracts.API
        package let authnMappingId: String
    }
}

extension Datadog.Path.V2 {
    public func authnMapping(_ authnMappingId: String) -> Datadog.Path.V2.AuthnMapping { .init(contract: contract, authnMappingId: authnMappingId) }
}

extension Datadog.Path.V2.AuthnMapping {
    public func get() async throws(Datadog.Failure) -> Datadog.AuthNMappingResponse { try await self.contract.v2.authnMappings.get(authnMappingId: self.authnMappingId) }

    public func update(data: Datadog.AuthNMappingUpdateData) async throws(Datadog.Failure) -> Datadog.AuthNMappingResponse {
        try await self.contract.v2.authnMappings.update(authnMappingId: self.authnMappingId, DatadogContracts1.V2.AuthnMappings.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.authnMappings.delete(authnMappingId: self.authnMappingId) }
}
