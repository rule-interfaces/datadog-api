import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DerivedMetrics: DerivedMetrics.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts14.V2.Metrics.DerivedMetrics.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts14.V2.Metrics.DerivedMetrics.Reply.CreateHeaders, Datadog.DerivedMetricResponse>
            func get(metricName: String) async throws(Datadog.Failure) -> Datadog.DerivedMetricResponse
            func replace(metricName: String, _ request: DatadogContracts14.V2.Metrics.DerivedMetrics.Request.Replace) async throws(Datadog.Failure) -> Datadog.DerivedMetricResponse
            func delete(metricName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics/derived-metrics"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.DerivedMetrics.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DatadogContracts14.V2.Metrics.DerivedMetrics.Reply.CreateHeaders>, HTTP.Reply.JSON<Datadog.DerivedMetricResponse.Codec>>,
            Datadog.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DatadogContracts14.V2.Metrics.DerivedMetrics.Reply.CreateHeaders.self), HTTP.Reply.JSON(Datadog.DerivedMetricResponse.coder)),
            or: Datadog.Failure.refusal
        )
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/derived-metrics"
        \.metricName
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/metrics/derived-metrics"
        \.metricName
        HTTP.Body.json(DatadogContracts14.V2.Metrics.DerivedMetrics.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/metrics/derived-metrics"
        \.metricName
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DerivedMetricCreateData

        public init(data: Datadog.DerivedMetricCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DerivedMetricCreateData

        public init(data: Datadog.DerivedMetricCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics {
    public enum Reply {}
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts14.V2.Metrics.DerivedMetrics.Reply.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
