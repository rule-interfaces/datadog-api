public import Datadog_Types
public import Datadog_Types_20
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts4.V2.Apicatalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Openapi: Openapi.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts4.V2.Apicatalog.Openapi.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateOpenAPIResponse
        }
    }
}

extension DatadogContracts4.V2.Apicatalog.Openapi: HTTP.Interface {}

extension DatadogContracts4.V2.Apicatalog.Openapi.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/apicatalog/openapi"
        HTTP.Body.multipart(DatadogContracts4.V2.Apicatalog.Openapi.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Apicatalog.Openapi {
    public enum Request {}
}

extension DatadogContracts4.V2.Apicatalog.Openapi.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var openapiSpecFile: HTTP.Body.Multipart.File?

        public init(openapiSpecFile: HTTP.Body.Multipart.File? = nil) {
            self.openapiSpecFile = openapiSpecFile
        }
    }
}

extension DatadogContracts4.V2.Apicatalog.Openapi.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(openapiSpecFile: files["openapi_spec_file"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["openapi_spec_file"] = openapiSpecFile.map { [$0] }
        return parts
    }
}

extension DatadogContracts4.V2.Apicatalog.Openapi.Request.Create {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
