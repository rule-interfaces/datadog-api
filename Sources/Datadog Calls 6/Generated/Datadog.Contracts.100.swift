public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_15

extension Datadog.Path.V1.ApplicationKey {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let key: String
    }
}

extension Datadog.Path.V1.ApplicationKey {
    public func callAsFunction(_ key: String) -> Datadog.Path.V1.ApplicationKey.Item { .init(contract: contract, key: key) }
}

extension Datadog.Path.V1.ApplicationKey.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse { try await self.contract.v1.applicationKey.get(key: self.key) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(hash: String? = nil, name: String? = nil, owner: String? = nil) async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse {
        try await self.contract.v1.applicationKey.update(key: self.key, DatadogContracts22.V1.ApplicationKey.Request.Update(hash: hash, name: name, owner: owner))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse { try await self.contract.v1.applicationKey.delete(key: self.key) }
}
