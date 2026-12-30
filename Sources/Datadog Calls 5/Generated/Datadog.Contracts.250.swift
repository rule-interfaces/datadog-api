public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2 {
    public struct IdentityProvider: Sendable {
        package let contract: DatadogContracts.API
        package let idpId: String
    }
}

extension Datadog.Path.V2 {
    public func identityProvider(_ idpId: String) -> Datadog.Path.V2.IdentityProvider { .init(contract: contract, idpId: idpId) }
}

extension Datadog.Path.V2.IdentityProvider {
    public func update(data: Datadog.IdentityProviderUpdateData) async throws(Datadog.Failure) -> Datadog.IdentityProviderResponse {
        try await self.contract.v2.identityProviders.update(idpId: self.idpId, DatadogContracts10.V2.IdentityProviders.Request.Update(data: data))
    }
}
