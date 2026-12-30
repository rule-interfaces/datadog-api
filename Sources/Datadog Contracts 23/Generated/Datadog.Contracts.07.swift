public import Datadog_Types
public import Datadog_Types_5
public import Datadog_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts23.V1.Metrics.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricsListResponse
            func get(metricName: String) async throws(Datadog.Failure) -> Datadog.V1MetricMetadata
            func update(metricName: String, _ request: DatadogContracts23.V1.Metrics.Request.Update) async throws(Datadog.Failure) -> Datadog.V1MetricMetadata
        }
    }
}

extension DatadogContracts23.V1.Metrics: HTTP.Interface {}

extension DatadogContracts23.V1.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/metrics"
        HTTP.Query.form(DatadogContracts23.V1.Metrics.Request.ListQuery.self)
    }
}

extension DatadogContracts23.V1.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/metrics"
        \.metricName
    }
}

extension DatadogContracts23.V1.Metrics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/metrics"
        \.metricName
        HTTP.Body.json(DatadogContracts23.V1.Metrics.Request.Update.self)
    }
}

extension DatadogContracts23.V1.Metrics {
    public enum Request {}
}

extension DatadogContracts23.V1.Metrics.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var from: Int64
        public var host: String?
        public var tagFilter: String?

        public init(from: Int64, host: String? = nil, tagFilter: String? = nil) {
            self.from = from
            self.host = host
            self.tagFilter = tagFilter
        }
    }
}

extension DatadogContracts23.V1.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var integration: String?
        public var perUnit: String?
        public var shortName: String?
        public var statsdInterval: Int64?
        public var type: String?
        public var unit: String?

        public init(description: String? = nil, integration: String? = nil, perUnit: String? = nil, shortName: String? = nil, statsdInterval: Int64? = nil, type: String? = nil, unit: String? = nil) {
            self.description = description
            self.integration = integration
            self.perUnit = perUnit
            self.shortName = shortName
            self.statsdInterval = statsdInterval
            self.type = type
            self.unit = unit
        }
    }
}
