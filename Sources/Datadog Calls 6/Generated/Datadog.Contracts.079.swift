public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_19

extension Datadog.Path.V2.User {
    public struct IdentityProviders: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.User {
    public var identityProviders: Datadog.Path.V2.User.IdentityProviders { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.User.IdentityProviders {
    public func list() async throws(Datadog.Failure) -> Datadog.UserOverrideIdentityProvidersResponse { try await self.contract.v2.users.identityProviders.list(userId: self.userId) }
}
