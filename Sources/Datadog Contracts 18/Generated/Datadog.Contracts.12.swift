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

extension DatadogContracts18.V2.Rum.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.RUMMetricsResponse
            func create(_ request: DatadogContracts18.V2.Rum.Config.Metrics.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMMetricResponse
            func get(metricId: String) async throws(Datadog.Failure) -> Datadog.RUMMetricResponse
            func update(metricId: String, _ request: DatadogContracts18.V2.Rum.Config.Metrics.Request.Update) async throws(Datadog.Failure) -> Datadog.RUMMetricResponse
            func delete(metricId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Config.Metrics: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Config.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/metrics"
    }
}

extension DatadogContracts18.V2.Rum.Config.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/config/metrics"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Config.Metrics.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/metrics"
        \.metricId
    }
}

extension DatadogContracts18.V2.Rum.Config.Metrics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/config/metrics"
        \.metricId
        HTTP.Body.json(DatadogContracts18.V2.Rum.Config.Metrics.Request.Update.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.Metrics.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/config/metrics"
        \.metricId
    }
}

extension DatadogContracts18.V2.Rum.Config.Metrics {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Config.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMMetricCreateData

        public init(data: Datadog.RUMMetricCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Rum.Config.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMMetricUpdateData

        public init(data: Datadog.RUMMetricUpdateData) {
            self.data = data
        }
    }
}
