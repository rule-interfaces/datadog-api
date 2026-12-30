public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_15
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct ApplicationKey: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var applicationKey: Datadog.Path.V1.ApplicationKey { .init(contract: contract) }
}

extension Datadog.Path.V1.ApplicationKey {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> Datadog.ApplicationKeyListResponse { try await self.contract.v1.applicationKey.list() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(hash: String? = nil, name: String? = nil, owner: String? = nil) async throws(Datadog.Failure) -> Datadog.V1ApplicationKeyResponse {
        try await self.contract.v1.applicationKey.create(DatadogContracts22.V1.ApplicationKey.Request.Create(hash: hash, name: name, owner: owner))
    }
}
