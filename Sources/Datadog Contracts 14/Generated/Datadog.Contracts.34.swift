import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ActiveConfigurations: ActiveConfigurations.Interface, Sendable {
        public protocol Interface {
            func list(
                metricName: String,
                _ query: DatadogContracts14.V2.Metrics.ActiveConfigurations.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.MetricSuggestedTagsAndAggregationsResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.ActiveConfigurations: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.ActiveConfigurations.List: HTTP.Operation {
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
        "active-configurations"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.ActiveConfigurations.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.ActiveConfigurations {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.ActiveConfigurations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("window[seconds]")
        public var windowSeconds: Int64?

        public init(windowSeconds: Int64? = nil) {
            self.windowSeconds = windowSeconds
        }
    }
}
