public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public struct OrganizationHandles: Sendable {
        package let contract: DatadogContracts.API
        package let organizationBindingId: String
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public var organizationHandles: Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.OrganizationHandles { .init(contract: contract, organizationBindingId: organizationBindingId) }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.OrganizationHandles {
    public func list() async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandlesResponse {
        try await self.contract.v2.integration.googleChat.organizations.organizationHandles.list(organizationBindingId: self.organizationBindingId)
    }

    public func create(data: Datadog.GoogleChatCreateOrganizationHandleRequestData) async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandleResponse {
        try await self.contract.v2.integration.googleChat.organizations.organizationHandles.create(
            organizationBindingId: self.organizationBindingId,
            DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Create(data: data)
        )
    }
}
