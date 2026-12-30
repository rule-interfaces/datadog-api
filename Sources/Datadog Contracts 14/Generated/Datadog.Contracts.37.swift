import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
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
    public struct Estimate: Estimate.Interface, Sendable {
        public protocol Interface {
            func get(metricName: String, _ query: DatadogContracts14.V2.Metrics.Estimate.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MetricEstimateResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.Estimate: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.Estimate.Get: HTTP.Operation {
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
        "estimate"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.Estimate.Request.GetQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.Estimate {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.Estimate.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[groups]")
        public var filterGroups: String?
        @Named("filter[exclude_tags_mode]")
        public var filterExcludeTagsMode: Bool?
        @Named("filter[hours_ago]")
        public var filterHoursAgo: Int32?
        @Named("filter[num_aggregations]")
        public var filterNumAggregations: Int32?
        @Named("filter[pct]")
        public var filterPct: Bool?
        @Named("filter[timespan_h]")
        public var filterTimespanH: Int32?

        public init(
            filterGroups: String? = nil,
            filterExcludeTagsMode: Bool? = nil,
            filterHoursAgo: Int32? = nil,
            filterNumAggregations: Int32? = nil,
            filterPct: Bool? = nil,
            filterTimespanH: Int32? = nil
        ) {
            self.filterGroups = filterGroups
            self.filterExcludeTagsMode = filterExcludeTagsMode
            self.filterHoursAgo = filterHoursAgo
            self.filterNumAggregations = filterNumAggregations
            self.filterPct = filterPct
            self.filterTimespanH = filterTimespanH
        }
    }
}
