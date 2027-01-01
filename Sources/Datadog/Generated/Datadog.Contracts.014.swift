public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Wif.Oidc {
    public struct ProviderStep: Sendable {
        package let contract: DatadogContracts.API
        package let providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Wif.Oidc {
    public func provider(_ providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Wif.Oidc.ProviderStep { .init(contract: contract, providerId: providerId) }
}

extension Datadog.Path.V2.Wif.Oidc.ProviderStep {
    public func get() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthProviderResponse { try await self.contract.v2.wif.oidc.provider.get(providerId: self.providerId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.wif.oidc.provider.delete(providerId: self.providerId) }
}
