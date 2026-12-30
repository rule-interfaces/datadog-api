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
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServerFilteringRules: ServerFilteringRules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleListResponse
            func create(_ request: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Create) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleMutationResponse
            func get(id: String, _ query: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleResponse
            func replace(id: String, _ request: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Replace) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleMutationResponse
            func update(id: String, _ request: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Update) async throws(Datadog.Failure) -> Datadog.MetricServerFilteringRuleMutationResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/server-filtering-rules"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics/server-filtering-rules"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/server-filtering-rules"
        \.id
        HTTP.Query.form(DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/metrics/server-filtering-rules"
        \.id
        HTTP.Body.json(DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/metrics/server-filtering-rules"
        \.id
        HTTP.Body.json(DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/metrics/server-filtering-rules"
        \.id
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var sort: String?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(sort: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil) {
            self.sort = sort
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricServerFilteringRuleCreateData

        public init(data: Datadog.MetricServerFilteringRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[search]")
        public var filterSearch: String?
        @Named("filter[type]")
        public var filterType: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery.FilterType?
        public var sort: String?

        public init(
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            filterSearch: String? = nil,
            filterType: DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery.FilterType? = nil,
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

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricServerFilteringRuleReplaceData

        public init(data: Datadog.MetricServerFilteringRuleReplaceData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricServerFilteringRuleUpdateData

        public init(data: Datadog.MetricServerFilteringRuleUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Metrics.ServerFilteringRules.Request.GetQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case metricServerFilteringMetricNames = "metric_server_filtering_metric_names"
        case metricServerFilteringPrefixes = "metric_server_filtering_prefixes"
        case metricServerFilteringExceptPrefixes = "metric_server_filtering_except_prefixes"
        case metricServerFilteringExceptMetricNames = "metric_server_filtering_except_metric_names"
    }
}
