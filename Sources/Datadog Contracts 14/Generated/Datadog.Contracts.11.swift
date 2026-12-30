public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.LogsMetricsResponse
            func create(_ request: DatadogContracts14.V2.Logs.Config.Metrics.Request.Create) async throws(Datadog.Failure) -> Datadog.LogsMetricResponse
            func get(metricId: String) async throws(Datadog.Failure) -> Datadog.LogsMetricResponse
            func update(metricId: String, _ request: DatadogContracts14.V2.Logs.Config.Metrics.Request.Update) async throws(Datadog.Failure) -> Datadog.LogsMetricResponse
            func delete(metricId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.Metrics: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Config.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/metrics"
    }
}

extension DatadogContracts14.V2.Logs.Config.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/config/metrics"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.Metrics.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/logs/config/metrics"
        \.metricId
    }
}

extension DatadogContracts14.V2.Logs.Config.Metrics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/logs/config/metrics"
        \.metricId
        HTTP.Body.json(DatadogContracts14.V2.Logs.Config.Metrics.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Logs.Config.Metrics.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/logs/config/metrics"
        \.metricId
    }
}

extension DatadogContracts14.V2.Logs.Config.Metrics {
    public enum Request {}
}

extension DatadogContracts14.V2.Logs.Config.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsMetricCreateData

        public init(data: Datadog.LogsMetricCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Logs.Config.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsMetricUpdateData

        public init(data: Datadog.LogsMetricUpdateData) {
            self.data = data
        }
    }
}
