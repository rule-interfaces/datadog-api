import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServerFilteringEntries: ServerFilteringEntries.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringEntryListResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringEntries: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.ServerFilteringEntries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/server-filtering-entries"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringEntries {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[search]")
        public var filterSearch: String?
        @Named("filter[type]")
        public var filterType: DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery.FilterType?
        public var sort: String?

        public init(
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            filterSearch: String? = nil,
            filterType: DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery.FilterType? = nil,
            sort: String? = nil
        ) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterSearch = filterSearch
            self.filterType = filterType
            self.sort = sort
        }
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringEntries.Request.ListQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case metricServerFilteringMetricNames = "metric_server_filtering_metric_names"
        case metricServerFilteringPrefixes = "metric_server_filtering_prefixes"
        case metricServerFilteringExceptPrefixes = "metric_server_filtering_except_prefixes"
        case metricServerFilteringExceptMetricNames = "metric_server_filtering_except_metric_names"
    }
}
