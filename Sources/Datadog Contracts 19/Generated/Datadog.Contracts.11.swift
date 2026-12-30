import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_4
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

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Series: Series.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: DatadogContracts19.V2.Series.Request.CreateHeaders,
                _ request: DatadogContracts19.V2.Series.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.IntakePayloadAccepted
        }
    }
}

extension DatadogContracts19.V2.Series: HTTP.Interface {}

extension DatadogContracts19.V2.Series.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/series"
        HTTP.Header.record(DatadogContracts19.V2.Series.Request.CreateHeaders.self)
        HTTP.Body.json(DatadogContracts19.V2.Series.Request.Create.self)
    }
}

extension DatadogContracts19.V2.Series {
    public enum Request {}
}

extension DatadogContracts19.V2.Series.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: DatadogContracts19.V2.Series.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts19.V2.Series.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts19.V2.Series.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var series: [Datadog.MetricSeries]

        public init(series: [Datadog.MetricSeries]) {
            self.series = series
        }
    }
}

extension DatadogContracts19.V2.Series.Request.CreateHeaders.Values.ContentEncoding {
    public var description: String { rawValue }
}

extension DatadogContracts19.V2.Series.Request.CreateHeaders.Values {
    public enum ContentEncoding: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case deflate
        case zstd1
        case gzip
    }
}

extension DatadogContracts19.V2.Series.Request.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts19.V2.Series.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: DatadogContracts19.V2.Series.Request.CreateHeaders.Values.ContentEncoding?

        public init(contentEncoding: DatadogContracts19.V2.Series.Request.CreateHeaders.Values.ContentEncoding? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}
