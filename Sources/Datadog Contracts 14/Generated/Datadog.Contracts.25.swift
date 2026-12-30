public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HistoricalMetricsConfigurations: HistoricalMetricsConfigurations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.HistoricalMetricsConfigurationResponse>
            func get(metricName: String) async throws(Datadog.Failure) -> Datadog.HistoricalMetricsConfigurationResponse
            func delete(metricName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics/historical-metrics-configurations"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Datadog.HistoricalMetricsConfigurationResponse.Codec>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Datadog.HistoricalMetricsConfigurationResponse.coder)), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/historical-metrics-configurations"
        \.metricName
    }
}

extension DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/metrics/historical-metrics-configurations"
        \.metricName
    }
}

extension DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.HistoricalMetricsConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.HistoricalMetricsConfigurationCreateData

        public init(data: Datadog.HistoricalMetricsConfigurationCreateData) {
            self.data = data
        }
    }
}
