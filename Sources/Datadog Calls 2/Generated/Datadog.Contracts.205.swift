public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public struct OrganizationHandle: Sendable {
        package let contract: DatadogContracts.API
        package let organizationBindingId: String
        package let handleId: String
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public func organizationHandle(_ handleId: String) -> Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.OrganizationHandle {
        .init(contract: contract, organizationBindingId: organizationBindingId, handleId: handleId)
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.OrganizationHandle {
    public func get() async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandleResponse {
        try await self.contract.v2.integration.googleChat.organizations.organizationHandles.get(organizationBindingId: self.organizationBindingId, handleId: self.handleId)
    }

    public func update(data: Datadog.GoogleChatUpdateOrganizationHandleRequestData) async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandleResponse {
        try await self.contract.v2.integration.googleChat.organizations.organizationHandles.update(
            organizationBindingId: self.organizationBindingId,
            handleId: self.handleId,
            DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) {
        try await self.contract.v2.integration.googleChat.organizations.organizationHandles.delete(organizationBindingId: self.organizationBindingId, handleId: self.handleId)
    }
}
