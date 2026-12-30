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
    public struct AgentFilteringRules: AgentFilteringRules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleListResponse
            func create(_ request: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Create) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleMutationResponse
            func get(id: String, _ query: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleResponse
            func replace(id: String, _ request: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Replace) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleMutationResponse
            func update(id: String, _ request: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Update) async throws(Datadog.Failure) -> Datadog.MetricAgentFilteringRuleMutationResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/agent-filtering-rules"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics/agent-filtering-rules"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/agent-filtering-rules"
        \.id
        HTTP.Query.form(DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/metrics/agent-filtering-rules"
        \.id
        HTTP.Body.json(DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Replace.self)
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/metrics/agent-filtering-rules"
        \.id
        HTTP.Body.json(DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/metrics/agent-filtering-rules"
        \.id
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Request {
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

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricAgentFilteringRuleCreateData

        public init(data: Datadog.MetricAgentFilteringRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[search]")
        public var filterSearch: String?
        @Named("filter[type]")
        public var filterType: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery.FilterType?
        public var sort: String?

        public init(
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            filterSearch: String? = nil,
            filterType: DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery.FilterType? = nil,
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

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricAgentFilteringRuleReplaceData

        public init(data: Datadog.MetricAgentFilteringRuleReplaceData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricAgentFilteringRuleUpdateData

        public init(data: Datadog.MetricAgentFilteringRuleUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts14.V2.Metrics.AgentFilteringRules.Request.GetQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case metricAgentFilteringMetricNames = "metric_agent_filtering_metric_names"
        case metricAgentFilteringPrefixes = "metric_agent_filtering_prefixes"
        case metricAgentFilteringExceptPrefixes = "metric_agent_filtering_except_prefixes"
        case metricAgentFilteringExceptMetricNames = "metric_agent_filtering_except_metric_names"
    }
}
