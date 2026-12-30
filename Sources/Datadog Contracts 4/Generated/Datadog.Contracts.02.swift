public import Byte
public import Coder
public import Datadog_Types
public import Datadog_Types_22
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts4.V2.Apicatalog.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Openapi: Openapi.Interface, Sendable {
        public protocol Interface {
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> [Byte]
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.Apicatalog.Api.Openapi.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.UpdateOpenAPIResponse
        }
    }
}

extension DatadogContracts4.V2.Apicatalog.Api.Openapi: HTTP.Interface {}

extension DatadogContracts4.V2.Apicatalog.Api.Openapi.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/apicatalog/api"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "openapi"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.Apicatalog.Api.Openapi.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/apicatalog/api"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "openapi"
        HTTP.Body.multipart(DatadogContracts4.V2.Apicatalog.Api.Openapi.Request.Replace.self)
    }
}

extension DatadogContracts4.V2.Apicatalog.Api.Openapi {
    public enum Request {}
}

extension DatadogContracts4.V2.Apicatalog.Api.Openapi.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var openapiSpecFile: HTTP.Body.Multipart.File?

        public init(openapiSpecFile: HTTP.Body.Multipart.File? = nil) {
            self.openapiSpecFile = openapiSpecFile
        }
    }
}

extension DatadogContracts4.V2.Apicatalog.Api.Openapi.Request.Replace {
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

extension DatadogContracts4.V2.Apicatalog.Api.Openapi.Request.Replace {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
