public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct ApiKey: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var apiKey: Datadog.Path.V1.ApiKey { .init(contract: contract) }
}

extension Datadog.Path.V1.ApiKey {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> Datadog.ApiKeyListResponse { try await self.contract.v1.apiKey.list() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(created: String? = nil, createdBy: String? = nil, key: String? = nil, name: String? = nil) async throws(Datadog.Failure) -> Datadog.ApiKeyResponse {
        try await self.contract.v1.apiKey.create(DatadogContracts22.V1.ApiKey.Request.Create(created: created, createdBy: createdBy, key: key, name: name))
    }
}
