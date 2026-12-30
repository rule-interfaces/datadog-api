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
    public struct FilteringRules: FilteringRules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts14.V2.Metrics.FilteringRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MetricFilteringRuleListResponse
        }
    }
}

extension DatadogContracts14.V2.Metrics.FilteringRules: HTTP.Interface {}

extension DatadogContracts14.V2.Metrics.FilteringRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/metrics/filtering-rules"
        HTTP.Query.form(DatadogContracts14.V2.Metrics.FilteringRules.Request.ListQuery.self)
    }
}

extension DatadogContracts14.V2.Metrics.FilteringRules {
    public enum Request {}
}

extension DatadogContracts14.V2.Metrics.FilteringRules.Request {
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
