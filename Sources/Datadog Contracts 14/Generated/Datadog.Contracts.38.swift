public import Datadog_Types
public import Datadog_Types_18
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagCardinalities: TagCardinalities.Interface, Sendable {
        public protocol Interface {
            func list(metricName: String) async throws(Datadog.Failure) -> Datadog.MetricTagCardinalitiesResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagCardinalities: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.TagCardinalities.List: HTTP.Operation {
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
        "tag-cardinalities"
    }
}
