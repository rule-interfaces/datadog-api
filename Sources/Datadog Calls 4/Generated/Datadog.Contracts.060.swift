public import Datadog_Calls_1
import Datadog_Contracts_18
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Datadog.Path.V2.SamlConfigurations {
    public struct IdpMetadata: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SamlConfigurations {
    public var idpMetadata: Datadog.Path.V2.SamlConfigurations.IdpMetadata { .init(contract: contract) }
}

extension Datadog.Path.V2.SamlConfigurations.IdpMetadata {
    public func create(idpFile: HTTP.Body.Multipart.File? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.samlConfigurations.idpMetadata.create(DatadogContracts18.V2.SamlConfigurations.IdpMetadata.Request.Create(idpFile: idpFile))
    }
}
