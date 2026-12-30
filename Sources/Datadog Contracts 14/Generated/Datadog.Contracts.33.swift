import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagIndexingRules: TagIndexingRules.Interface, Sendable {
        public protocol Interface {
            var order: DatadogContracts14.V2.Metrics.TagIndexingRules.Order { get }
            func list(_ query: DatadogContracts14.V2.Metrics.TagIndexingRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TagIndexingRulesResponse
            func create(_ request: DatadogContracts14.V2.Metrics.TagIndexingRules.Request.Create) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleResponse
            func update(id: String, _ request: DatadogContracts14.V2.Metrics.TagIndexingRules.Request.Update) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleResponse
            func delete(id: String) async throws(Datadog.Failure)
            func list(metricName: String) async throws(Datadog.Failure) -> Datadog.TagIndexingRulesResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/tag-indexing-rules"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.TagIndexingRules.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics/tag-indexing-rules"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.TagIndexingRules.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/tag-indexing-rules"
        \.id
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/metrics/tag-indexing-rules"
        \.id
        HTTP.Body.json(DatadogContracts14.V2.Metrics.TagIndexingRules.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/metrics/tag-indexing-rules"
        \.id
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.ListMetricName: HTTP.Operation {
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
        "tag-indexing-rules"
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var search: String?

        public init(pageLimit: Int64? = nil, pageOffset: Int64? = nil, search: String? = nil) {
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.search = search
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleCreateData

        public init(data: Datadog.TagIndexingRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagIndexingRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleUpdateData

        public init(data: Datadog.TagIndexingRuleUpdateData) {
            self.data = data
        }
    }
}
