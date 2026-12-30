import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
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
    public struct TagAggregationRules: TagAggregationRules.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleListResponse
            func create(_ request: DatadogContracts14.V2.Metrics.TagAggregationRules.Request.Create) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleMutationResponse
            func get(id: String, _ query: DatadogContracts14.V2.Metrics.TagAggregationRules.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleResponse
            func update(id: String, _ request: DatadogContracts14.V2.Metrics.TagAggregationRules.Request.Update) async throws(Datadog.Failure) -> Datadog.MetricTagAggregationRuleMutationResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/tag-aggregation-rules"
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/metrics/tag-aggregation-rules"
        HTTP.Body.json(DatadogContracts14.V2.Metrics.TagAggregationRules.Request.Create.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/tag-aggregation-rules"
        \.id
        HTTP.Query.form(DatadogContracts14.V2.Metrics.TagAggregationRules.Request.GetQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/metrics/tag-aggregation-rules"
        \.id
        HTTP.Body.json(DatadogContracts14.V2.Metrics.TagAggregationRules.Request.Update.self)
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/metrics/tag-aggregation-rules"
        \.id
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricTagAggregationRuleCreateData

        public init(data: Datadog.MetricTagAggregationRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[search]")
        public var filterSearch: String?

        public init(pageOffset: Int64? = nil, pageLimit: Int64? = nil, filterSearch: String? = nil) {
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.filterSearch = filterSearch
        }
    }
}

extension DatadogContracts14.V2.Metrics.TagAggregationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MetricTagAggregationRuleUpdateData

        public init(data: Datadog.MetricTagAggregationRuleUpdateData) {
            self.data = data
        }
    }
}
