public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public struct TargetAudience: Sendable {
        package let contract: DatadogContracts.API
        package let organizationBindingId: String
        package let targetAudienceId: String
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public func targetAudience(_ targetAudienceId: String) -> Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.TargetAudience {
        .init(contract: contract, organizationBindingId: organizationBindingId, targetAudienceId: targetAudienceId)
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.TargetAudience {
    public func get() async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudienceResponse {
        try await self.contract.v2.integration.googleChat.organizations.targetAudiences.get(organizationBindingId: self.organizationBindingId, targetAudienceId: self.targetAudienceId)
    }

    public func update(data: Datadog.GoogleChatTargetAudienceUpdateRequestData) async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudienceResponse {
        try await self.contract.v2.integration.googleChat.organizations.targetAudiences.update(
            organizationBindingId: self.organizationBindingId,
            targetAudienceId: self.targetAudienceId,
            DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) {
        try await self.contract.v2.integration.googleChat.organizations.targetAudiences.delete(organizationBindingId: self.organizationBindingId, targetAudienceId: self.targetAudienceId)
    }
}
