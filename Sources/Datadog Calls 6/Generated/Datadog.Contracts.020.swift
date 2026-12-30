public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct Provider: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2 {
    public func provider(_ id: String) -> Datadog.Path.V2.Provider { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Provider {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayProviderResponse { try await self.contract.v2.providers.get(id: self.id) }

    public func update(data: Datadog.AiGatewayProviderUpdateData) async throws(Datadog.Failure) -> Datadog.AiGatewayProviderResponse {
        try await self.contract.v2.providers.update(id: self.id, DatadogContracts16.V2.Providers.Request.Update(data: data))
    }

    public func delete(force: Bool? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.providers.delete(id: self.id, DatadogContracts16.V2.Providers.Request.DeleteQuery(force: force))
    }
}
