import Coder_Macros
public import Datadog_Types
public import Datadog_Types_9
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DatadogContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cilogs: Cilogs.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: DatadogContracts5.V2.Cilogs.Request.CreateHeaders, _ request: [Datadog.CILogItem]) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts5.V2.Cilogs: HTTP.Interface {}

extension DatadogContracts5.V2.Cilogs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cilogs"
        HTTP.Header.record(DatadogContracts5.V2.Cilogs.Request.CreateHeaders.self)
        HTTP.Body.json([Datadog.CILogItem].self)
        HTTP.Target.Host("http-intake.logs.{site}", from: "api.{site}")
    }
}

extension DatadogContracts5.V2.Cilogs {
    public enum Request {}
}

extension DatadogContracts5.V2.Cilogs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts5.V2.Cilogs.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts5.V2.Cilogs.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts5.V2.Cilogs.Request.CreateHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts5.V2.Cilogs.Request.CreateHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case identity
        case gzip
    }
}

extension DatadogContracts5.V2.Cilogs.Request.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts5.V2.Cilogs.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts5.V2.Cilogs.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts5.V2.Cilogs.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}
