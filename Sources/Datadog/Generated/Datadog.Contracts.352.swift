public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_4
public import Datadog_Types_6
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Datadog.Path.V1 {
    public struct OrgStep: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V1 {
    public func org(_ publicId: String) -> Datadog.Path.V1.OrgStep { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V1.OrgStep {
    public func get() async throws(Datadog.Failure) -> Datadog.OrganizationResponse { try await self.contract.v1.org.get(publicId: self.publicId) }

    public func update(
        billing: Datadog.OrganizationBilling? = nil,
        created: String? = nil,
        description: String? = nil,
        name: String? = nil,
        publicId: String? = nil,
        settings: Datadog.OrganizationSettings? = nil,
        subscription: Datadog.OrganizationSubscription? = nil,
        trial: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.OrganizationResponse {
        try await self.contract.v1.org.update(
            publicId: self.publicId,
            DatadogContracts14.V1.Org.Request.Update(
                billing: billing,
                created: created,
                description: description,
                name: name,
                publicId: publicId,
                settings: settings,
                subscription: subscription,
                trial: trial
            )
        )
    }

    public func downgrade() async throws(Datadog.Failure) -> Datadog.OrgDowngradedResponse { try await self.contract.v1.org.downgrade(publicId: self.publicId) }

    public func idpMetadata(idpFile: HTTP.Body.Multipart.File) async throws(Datadog.Failure) -> Datadog.IdpResponse {
        try await self.contract.v1.org.idpMetadata(publicId: self.publicId, DatadogContracts14.V1.Org.Request.IdpMetadata(idpFile: idpFile))
    }
}
