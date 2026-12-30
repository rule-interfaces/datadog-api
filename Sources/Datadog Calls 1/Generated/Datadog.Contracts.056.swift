public import Byte
public import Coder
import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_22
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_9562

extension Datadog.Path.V2.Apicatalog.Api.Item {
    public struct Openapi: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Apicatalog.Api.Item {
    public var openapi: Datadog.Path.V2.Apicatalog.Api.Item.Openapi { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Apicatalog.Api.Item.Openapi {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Datadog.Failure) -> [Byte] { try await self.contract.v2.apicatalog.api.openapi.get(id: self.id) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(openapiSpecFile: HTTP.Body.Multipart.File? = nil) async throws(Datadog.Failure) -> Datadog.UpdateOpenAPIResponse {
        try await self.contract.v2.apicatalog.api.openapi.replace(id: self.id, DatadogContracts4.V2.Apicatalog.Api.Openapi.Request.Replace(openapiSpecFile: openapiSpecFile))
    }
}
