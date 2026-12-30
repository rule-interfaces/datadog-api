import Coder_Macros
public import Datadog_Types
public import Datadog_Types_7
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
public import JSON_Macros

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Series: Series.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: DatadogContracts23.V1.Series.Request.CreateHeaders,
                _ request: DatadogContracts23.V1.Series.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.V1IntakePayloadAccepted
        }
    }
}

extension DatadogContracts23.V1.Series: HTTP.Interface {}

extension DatadogContracts23.V1.Series.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/series"
        HTTP.Header.record(DatadogContracts23.V1.Series.Request.CreateHeaders.self)
        HTTP.Body.json(DatadogContracts23.V1.Series.Request.Create.self, type: "text", subtype: "json")
    }
}

extension DatadogContracts23.V1.Series {
    public enum Request {}
}

extension DatadogContracts23.V1.Series.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts23.V1.Series.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts23.V1.Series.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts23.V1.Series.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var series: [Datadog.Series]

        public init(series: [Datadog.Series]) {
            self.series = series
        }
    }
}

extension DatadogContracts23.V1.Series.Request.CreateHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts23.V1.Series.Request.CreateHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case deflate
        case gzip
    }
}

extension DatadogContracts23.V1.Series.Request.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts23.V1.Series.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts23.V1.Series.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts23.V1.Series.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}
