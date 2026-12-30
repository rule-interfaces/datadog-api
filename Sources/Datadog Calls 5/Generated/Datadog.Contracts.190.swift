public import Datadog_Calls_1
import Datadog_Contracts_4
public import Datadog_Types_24
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct ApiKey: Sendable {
        package let contract: DatadogContracts.API
        package let apiKeyId: String
    }
}

extension Datadog.Path.V2 {
    public func apiKey(_ apiKeyId: String) -> Datadog.Path.V2.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension Datadog.Path.V2.ApiKey {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.APIKeyResponse {
        try await self.contract.v2.apiKeys.get(apiKeyId: self.apiKeyId, DatadogContracts4.V2.ApiKeys.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.APIKeyUpdateData) async throws(Datadog.Failure) -> Datadog.APIKeyResponse {
        try await self.contract.v2.apiKeys.update(apiKeyId: self.apiKeyId, DatadogContracts4.V2.ApiKeys.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.apiKeys.delete(apiKeyId: self.apiKeyId) }
}
