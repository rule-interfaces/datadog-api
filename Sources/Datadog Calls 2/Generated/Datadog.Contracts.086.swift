public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17

extension Datadog.Path.V2 {
    public struct IdentityProviders: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var identityProviders: Datadog.Path.V2.IdentityProviders { .init(contract: contract) }
}

extension Datadog.Path.V2.IdentityProviders {
    public func list() async throws(Datadog.Failure) -> Datadog.IdentityProvidersResponse { try await self.contract.v2.identityProviders.list() }
}
