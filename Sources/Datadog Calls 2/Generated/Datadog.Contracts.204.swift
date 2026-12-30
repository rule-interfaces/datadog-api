public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_11
public import Datadog_Types_17

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public struct TargetAudiences: Sendable {
        package let contract: DatadogContracts.API
        package let organizationBindingId: String
    }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding {
    public var targetAudiences: Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.TargetAudiences { .init(contract: contract, organizationBindingId: organizationBindingId) }
}

extension Datadog.Path.V2.Integration.GoogleChat.OrganizationBinding.TargetAudiences {
    public func list() async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudiencesResponse {
        try await self.contract.v2.integration.googleChat.organizations.targetAudiences.list(organizationBindingId: self.organizationBindingId)
    }

    public func create(data: Datadog.GoogleChatTargetAudienceCreateRequestData) async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudienceResponse {
        try await self.contract.v2.integration.googleChat.organizations.targetAudiences.create(
            organizationBindingId: self.organizationBindingId,
            DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request.Create(data: data)
        )
    }
}
