public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_17

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public struct DelegatedUser: Sendable {
        package let contract: DatadogContracts.API
        package let organizationBindingId: String
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public var delegatedUser: Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.DelegatedUser { .init(contract: contract, organizationBindingId: organizationBindingId) }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.DelegatedUser {
    public func get() async throws(Datadog.Failure) -> Datadog.GoogleChatDelegatedUserResponse {
        try await self.contract.v2.integration.googleChat.organizations.delegatedUser.get(organizationBindingId: self.organizationBindingId)
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.googleChat.organizations.delegatedUser.delete(organizationBindingId: self.organizationBindingId) }
}
