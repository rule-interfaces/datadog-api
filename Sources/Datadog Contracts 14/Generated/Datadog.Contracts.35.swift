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
    public struct AllTags: AllTags.Interface, Sendable {
        public protocol Interface {
            func list(metricName: String, _ query: DatadogContracts14.V2.Metrics.AllTags.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricAllTagsResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.AllTags: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.AllTags.List: HTTP.Operation {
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
        "all-tags"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.AllTags.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.AllTags {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.AllTags.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("window[seconds]")
        public var windowSeconds: Int64?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[match]")
        public var filterMatch: String?
        @Named("filter[include_tag_values]")
        public var filterIncludeTagValues: Bool?
        @Named("filter[allow_partial]")
        public var filterAllowPartial: Bool?
        @Named("page[limit]")
        public var pageLimit: Int32?

        public init(windowSeconds: Int64? = nil, filterTags: String? = nil, filterMatch: String? = nil, filterIncludeTagValues: Bool? = nil, filterAllowPartial: Bool? = nil, pageLimit: Int32? = nil) {
            self.windowSeconds = windowSeconds
            self.filterTags = filterTags
            self.filterMatch = filterMatch
            self.filterIncludeTagValues = filterIncludeTagValues
            self.filterAllowPartial = filterAllowPartial
            self.pageLimit = pageLimit
        }
    }
}
