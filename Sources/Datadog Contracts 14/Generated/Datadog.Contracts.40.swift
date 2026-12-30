public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_23
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(metricName: String) async throws(Datadog.Failure) -> Datadog.MetricTagConfigurationResponse
            func create(metricName: String, _ request: DatadogContracts14.V2.Metrics.Tags.Request.Create) async throws(Datadog.Failure) -> Datadog.MetricTagConfigurationResponse
            func update(metricName: String, _ request: DatadogContracts14.V2.Metrics.Tags.Request.Update) async throws(Datadog.Failure) -> Datadog.MetricTagConfigurationResponse
            func delete(metricName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.Tags: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/metrics/agent-filtering-rules/{}",
            "api/v2/metrics/derived-metrics/{}",
            "api/v2/metrics/historical-metrics-configurations/{}",
            "api/v2/metrics/server-filtering-rules/{}",
            "api/v2/metrics/tag-aggregation-rules/{}",
            "api/v2/metrics/tag-indexing-rules/{}"
        )
        "api/v2/metrics"
        \.metricName
        "tags"
    }
}

extension DatadogContracts14.V2.Metrics.Tags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics"
        \.metricName
        "tags"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.Tags.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Metrics.Tags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v2/metrics/agent-filtering-rules/{}", "api/v2/metrics/server-filtering-rules/{}", "api/v2/metrics/tag-aggregation-rules/{}")
        "api/v2/metrics"
        \.metricName
        "tags"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.Tags.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Metrics.Tags.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except(
            "api/v2/metrics/agent-filtering-rules/{}",
            "api/v2/metrics/derived-metrics/{}",
            "api/v2/metrics/historical-metrics-configurations/{}",
            "api/v2/metrics/server-filtering-rules/{}",
            "api/v2/metrics/tag-aggregation-rules/{}",
            "api/v2/metrics/tag-indexing-rules/{}"
        )
        "api/v2/metrics"
        \.metricName
        "tags"
    }
}

extension DatadogContracts14.V2.Metrics.Tags {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricTagConfigurationCreateData

        public init(data: Datadog.MetricTagConfigurationCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricTagConfigurationUpdateData

        public init(data: Datadog.MetricTagConfigurationUpdateData) {
            self.data = data
        }
    }
}
