public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts14.V2.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListTagIndexingRuleExemptions: ListTagIndexingRuleExemptions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionsResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/list-tag-indexing-rule-exemptions"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.ListTagIndexingRuleExemptions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[metric_prefix]")
        public var filterMetricPrefix: String?
        @Named("filter[safe]")
        public var filterSafe: Bool?
        @Named("filter[tag_indexing_rule_id]")
        public var filterTagIndexingRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sort: String?
        @Named("page[size]")
        public var pageSize: Int32?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(
            filterMetricPrefix: String? = nil,
            filterSafe: Bool? = nil,
            filterTagIndexingRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sort: String? = nil,
            pageSize: Int32? = nil,
            pageCursor: String? = nil
        ) {
            self.filterMetricPrefix = filterMetricPrefix
            self.filterSafe = filterSafe
            self.filterTagIndexingRuleId = filterTagIndexingRuleId
            self.sort = sort
            self.pageSize = pageSize
            self.pageCursor = pageCursor
        }
    }
}
