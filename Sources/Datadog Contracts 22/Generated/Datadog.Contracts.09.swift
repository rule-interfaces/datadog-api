import Coder_Macros
public import Datadog_Types
public import Datadog_Types_2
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

extension DatadogContracts22.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DistributionPoints: DistributionPoints.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: DatadogContracts22.V1.DistributionPoints.Request.CreateHeaders,
                _ request: DatadogContracts22.V1.DistributionPoints.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.V1IntakePayloadAccepted
        }
    }
}

extension DatadogContracts22.V1.DistributionPoints: HTTP.Interface {}

extension DatadogContracts22.V1.DistributionPoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/distribution_points"
        HTTP.Header.record(DatadogContracts22.V1.DistributionPoints.Request.CreateHeaders.self)
        HTTP.Body.json(DatadogContracts22.V1.DistributionPoints.Request.Create.self, type: "text", subtype: "json")
    }
}

extension DatadogContracts22.V1.DistributionPoints {
    public enum Request {}
}

extension DatadogContracts22.V1.DistributionPoints.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentEncoding: String?

        public init(contentEncoding: String? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}

extension DatadogContracts22.V1.DistributionPoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var series: [Datadog.DistributionPointsSeries]

        public init(series: [Datadog.DistributionPointsSeries]) {
            self.series = series
        }
    }
}

extension DatadogContracts22.V1.DistributionPoints.Request.CreateHeaders {
    public static var names: [String] { ["Content-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentEncoding: values.contentEncoding)
    }

    public var values: Values { .init(contentEncoding: contentEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts22.V1.DistributionPoints.Request.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Content-Encoding")
        public var contentEncoding: String?

        public init(contentEncoding: String? = nil) {
            self.contentEncoding = contentEncoding
        }
    }
}
