public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Wif.Oidc {
    public struct Provider: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Oidc {
    public var provider: Datadog.Path.V2.Wif.Oidc.Provider { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Oidc.Provider {
    public func list() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthProvidersResponse { try await self.contract.v2.wif.oidc.provider.list() }

    public func create(data: Datadog.OIDCCloudAuthProviderCreateData) async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthProviderResponse {
        try await self.contract.v2.wif.oidc.provider.create(DatadogContracts13.V2.Wif.Oidc.Provider.Request.Create(data: data))
    }
}
