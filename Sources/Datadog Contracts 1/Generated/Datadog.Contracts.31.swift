public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.Apm.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.SpansMetricsResponse
            func create(_ request: DatadogContracts1.V2.Apm.Config.Metrics.Request.Create) async throws(Datadog.Failure) -> Datadog.SpansMetricResponse
            func get(metricId: String) async throws(Datadog.Failure) -> Datadog.SpansMetricResponse
            func update(metricId: String, _ request: DatadogContracts1.V2.Apm.Config.Metrics.Request.Update) async throws(Datadog.Failure) -> Datadog.SpansMetricResponse
            func delete(metricId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.Apm.Config.Metrics: HTTP.Interface {}

extension DatadogContracts1.V2.Apm.Config.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/apm/config/metrics"
    }
}

extension DatadogContracts1.V2.Apm.Config.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/apm/config/metrics"
        HTTP.Body.json(DatadogContracts1.V2.Apm.Config.Metrics.Request.Create.self)
    }
}

extension DatadogContracts1.V2.Apm.Config.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/apm/config/metrics"
        \.metricId
    }
}

extension DatadogContracts1.V2.Apm.Config.Metrics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/apm/config/metrics"
        \.metricId
        HTTP.Body.json(DatadogContracts1.V2.Apm.Config.Metrics.Request.Update.self)
    }
}

extension DatadogContracts1.V2.Apm.Config.Metrics.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/apm/config/metrics"
        \.metricId
    }
}

extension DatadogContracts1.V2.Apm.Config.Metrics {
    public enum Request {}
}

extension DatadogContracts1.V2.Apm.Config.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SpansMetricCreateData

        public init(data: Datadog.SpansMetricCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.Apm.Config.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SpansMetricUpdateData

        public init(data: Datadog.SpansMetricUpdateData) {
            self.data = data
        }
    }
}
