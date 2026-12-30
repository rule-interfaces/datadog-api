public import Byte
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

extension DatadogContracts24.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Input: Input.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: DatadogContracts24.V1.Input.Request.CreateQuery,
                _ headers: DatadogContracts24.V1.Input.Request.CreateHeaders,
                _ request: [Datadog.V1HTTPLogItem]
            ) async throws(Datadog.Failure) -> JSON
            func createLogplex(
                _ query: DatadogContracts24.V1.Input.Request.CreateLogplexQuery,
                _ headers: DatadogContracts24.V1.Input.Request.CreateLogplexHeaders,
                _ request: [Byte]
            ) async throws(Datadog.Failure) -> JSON
            func createText(
                _ query: DatadogContracts24.V1.Input.Request.CreateTextQuery,
                _ headers: DatadogContracts24.V1.Input.Request.CreateTextHeaders,
                _ request: String
            ) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts24.V1.Input: HTTP.Interface {}

extension DatadogContracts24.V1.Input.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/input"
        HTTP.Query.form(DatadogContracts24.V1.Input.Request.CreateQuery.self)
        HTTP.Header.record(DatadogContracts24.V1.Input.Request.CreateHeaders.self)
        HTTP.Body.json([Datadog.V1HTTPLogItem].self)
        HTTP.Target.Host("http-intake.logs.{site}", from: "api.{site}")
    }
}

extension DatadogContracts24.V1.Input.CreateLogplex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/input"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/logplex-1"))
        HTTP.Query.form(DatadogContracts24.V1.Input.Request.CreateLogplexQuery.self)
        HTTP.Header.record(DatadogContracts24.V1.Input.Request.CreateLogplexHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "logplex-1"))
        HTTP.Target.Host("http-intake.logs.{site}", from: "api.{site}")
    }
}

extension DatadogContracts24.V1.Input.CreateText: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/input"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/plain"))
        HTTP.Query.form(DatadogContracts24.V1.Input.Request.CreateTextQuery.self)
        HTTP.Header.record(DatadogContracts24.V1.Input.Request.CreateTextHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Text())
        HTTP.Target.Host("http-intake.logs.{site}", from: "api.{site}")
    }
}

extension DatadogContracts24.V1.Input {
    public enum Request {}
}

extension DatadogContracts24.V1.Input.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var ddtags: String?

        public init(ddtags: String? = nil) {
            self.ddtags = ddtags
        }
    }
}

extension DatadogContracts24.V1.Input.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts24.V1.Input.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts24.V1.Input.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts24.V1.Input.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateLogplexQuery: Hashable, Sendable, Form::Form.Coded {
        public var ddtags: String?

        public init(ddtags: String? = nil) {
            self.ddtags = ddtags
        }
    }
}

extension DatadogContracts24.V1.Input.Request {
    public struct CreateLogplexHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts24.V1.Input.Request.CreateLogplexHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts24.V1.Input.Request.CreateLogplexHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts24.V1.Input.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateTextQuery: Hashable, Sendable, Form::Form.Coded {
        public var ddtags: String?

        public init(ddtags: String? = nil) {
            self.ddtags = ddtags
        }
    }
}

extension DatadogContracts24.V1.Input.Request {
    public struct CreateTextHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts24.V1.Input.Request.CreateTextHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts24.V1.Input.Request.CreateTextHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts24.V1.Input.Request.CreateHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts24.V1.Input.Request.CreateHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case gzip
        case deflate
    }
}

extension DatadogContracts24.V1.Input.Request.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts24.V1.Input.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts24.V1.Input.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts24.V1.Input.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts24.V1.Input.Request.CreateLogplexHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts24.V1.Input.Request.CreateLogplexHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case gzip
        case deflate
    }
}

extension DatadogContracts24.V1.Input.Request.CreateLogplexHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts24.V1.Input.Request.CreateLogplexHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts24.V1.Input.Request.CreateLogplexHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts24.V1.Input.Request.CreateLogplexHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts24.V1.Input.Request.CreateTextHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts24.V1.Input.Request.CreateTextHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case gzip
        case deflate
    }
}

extension DatadogContracts24.V1.Input.Request.CreateTextHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts24.V1.Input.Request.CreateTextHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts24.V1.Input.Request.CreateTextHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts24.V1.Input.Request.CreateTextHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}
