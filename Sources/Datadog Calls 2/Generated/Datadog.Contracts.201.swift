public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23

extension Datadog.Path.V2.Integration.GoogleChat {
    public struct OrganizationBinding: Sendable {
        package let contract: DatadogContracts.API
        package let organizationBindingId: String
    }
}

extension Datadog.Path.V2.Integration.GoogleChat {
    public func organizationBinding(_ organizationBindingId: String) -> Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
        .init(contract: contract, organizationBindingId: organizationBindingId)
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public func get() async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationResponse {
        try await self.contract.v2.integration.googleChat.organizations.get(organizationBindingId: self.organizationBindingId)
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.googleChat.organizations.delete(organizationBindingId: self.organizationBindingId) }
}
