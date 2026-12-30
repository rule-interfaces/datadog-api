public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_9

extension Datadog.Path.V2.User.Relationships {
    public struct IdentityProviders: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.User.Relationships {
    public var identityProviders: Datadog.Path.V2.User.Relationships.IdentityProviders { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.User.Relationships.IdentityProviders {
    public func update(data: [Datadog.UserRelationshipIdentityProviderData]) async throws(Datadog.Failure) {
        try await self.contract.v2.users.relationships.identityProviders.update(userId: self.userId, DatadogContracts21.V2.Users.Relationships.IdentityProviders.Request.Update(data: data))
    }
}
