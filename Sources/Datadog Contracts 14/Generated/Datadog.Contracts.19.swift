public import Byte
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_3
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

extension DatadogContracts14.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var analytics: DatadogContracts14.V2.Logs.Analytics { get }
            var archiveSearches: DatadogContracts14.V2.Logs.ArchiveSearches { get }
            var config: DatadogContracts14.V2.Logs.Config { get }
            var events: DatadogContracts14.V2.Logs.Events { get }
            func create(
                _ query: DatadogContracts14.V2.Logs.Request.CreateQuery,
                _ headers: DatadogContracts14.V2.Logs.Request.CreateHeaders,
                _ request: [Datadog.HTTPLogItem]
            ) async throws(Datadog.Failure) -> JSON
            func createLogplex(
                _ query: DatadogContracts14.V2.Logs.Request.CreateLogplexQuery,
                _ headers: DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders,
                _ request: [Byte]
            ) async throws(Datadog.Failure) -> JSON
            func createText(
                _ query: DatadogContracts14.V2.Logs.Request.CreateTextQuery,
                _ headers: DatadogContracts14.V2.Logs.Request.CreateTextHeaders,
                _ request: String
            ) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts14.V2.Logs: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs"
        HTTP.Query.form(DatadogContracts14.V2.Logs.Request.CreateQuery.self)
        HTTP.Header.record(DatadogContracts14.V2.Logs.Request.CreateHeaders.self)
        HTTP.Body.json([Datadog.HTTPLogItem].self)
        HTTP.Target.Host("http-intake.logs.{site}", from: "api.{site}")
    }
}

extension DatadogContracts14.V2.Logs.CreateLogplex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/logplex-1"))
        HTTP.Query.form(DatadogContracts14.V2.Logs.Request.CreateLogplexQuery.self)
        HTTP.Header.record(DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "logplex-1"))
        HTTP.Target.Host("http-intake.logs.{site}", from: "api.{site}")
    }
}

extension DatadogContracts14.V2.Logs.CreateText: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/plain"))
        HTTP.Query.form(DatadogContracts14.V2.Logs.Request.CreateTextQuery.self)
        HTTP.Header.record(DatadogContracts14.V2.Logs.Request.CreateTextHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Text())
        HTTP.Target.Host("http-intake.logs.{site}", from: "api.{site}")
    }
}

extension DatadogContracts14.V2.Logs {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var ddtags: String?

        public init(ddtags: String? = nil) {
            self.ddtags = ddtags
        }
    }
}

extension DatadogContracts14.V2.Logs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts14.V2.Logs.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts14.V2.Logs.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts14.V2.Logs.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateLogplexQuery: Hashable, Sendable, Form::Form.Coded {
        public var ddtags: String?

        public init(ddtags: String? = nil) {
            self.ddtags = ddtags
        }
    }
}

extension DatadogContracts14.V2.Logs.Request {
    public struct CreateLogplexHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts14.V2.Logs.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateTextQuery: Hashable, Sendable, Form::Form.Coded {
        public var ddtags: String?

        public init(ddtags: String? = nil) {
            self.ddtags = ddtags
        }
    }
}

extension DatadogContracts14.V2.Logs.Request {
    public struct CreateTextHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts14.V2.Logs.Request.CreateTextHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts14.V2.Logs.Request.CreateTextHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts14.V2.Logs.Request.CreateHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Logs.Request.CreateHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case identity
        case gzip
        case deflate
    }
}

extension DatadogContracts14.V2.Logs.Request.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts14.V2.Logs.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts14.V2.Logs.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts14.V2.Logs.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case identity
        case gzip
        case deflate
    }
}

extension DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts14.V2.Logs.Request.CreateLogplexHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts14.V2.Logs.Request.CreateTextHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Logs.Request.CreateTextHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case identity
        case gzip
        case deflate
    }
}

extension DatadogContracts14.V2.Logs.Request.CreateTextHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts14.V2.Logs.Request.CreateTextHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts14.V2.Logs.Request.CreateTextHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts14.V2.Logs.Request.CreateTextHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}
