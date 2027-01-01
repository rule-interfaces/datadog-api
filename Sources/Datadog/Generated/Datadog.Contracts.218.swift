public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_9

extension Datadog.Path.V1.ApiKey {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let key: String
    }
}

extension Datadog.Path.V1.ApiKey {
    public func callAsFunction(_ key: String) -> Datadog.Path.V1.ApiKey.Item { .init(contract: contract, key: key) }
}

extension Datadog.Path.V1.ApiKey.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Datadog.Failure) -> Datadog.ApiKeyResponse { try await self.contract.v1.apiKey.get(key: self.key) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(created: String? = nil, createdBy: String? = nil, key: String? = nil, name: String? = nil) async throws(Datadog.Failure) -> Datadog.ApiKeyResponse {
        try await self.contract.v1.apiKey.update(key: self.key, DatadogContracts13.V1.ApiKey.Request.Update(created: created, createdBy: createdBy, key: key, name: name))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Datadog.Failure) -> Datadog.ApiKeyResponse { try await self.contract.v1.apiKey.delete(key: self.key) }
}
