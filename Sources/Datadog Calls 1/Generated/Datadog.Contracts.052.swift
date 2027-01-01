import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_20
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Datadog.Path.V2.Apicatalog {
    public struct Openapi: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Apicatalog {
    public var openapi: Datadog.Path.V2.Apicatalog.Openapi { .init(contract: contract) }
}

extension Datadog.Path.V2.Apicatalog.Openapi {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(openapiSpecFile: HTTP.Body.Multipart.File? = nil) async throws(Datadog.Failure) -> Datadog.CreateOpenAPIResponse {
        try await self.contract.v2.apicatalog.openapi.create(DatadogContracts1.V2.Apicatalog.Openapi.Request.Create(openapiSpecFile: openapiSpecFile))
    }
}
