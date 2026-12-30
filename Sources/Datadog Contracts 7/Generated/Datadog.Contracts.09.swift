import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts7.V2.Dashboards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts7.V2.Dashboards.Usage.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListDashboardsUsageResponse
            func get(dashboardId: String) async throws(Datadog.Failure) -> Datadog.DashboardUsageResponse
        }
    }
}

extension DatadogContracts7.V2.Dashboards.Usage: HTTP.Interface {}

extension DatadogContracts7.V2.Dashboards.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dashboards/usage"
        HTTP.Query.form(DatadogContracts7.V2.Dashboards.Usage.Request.ListQuery.self)
    }
}

extension DatadogContracts7.V2.Dashboards.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dashboards"
        \.dashboardId
        "usage"
    }
}

extension DatadogContracts7.V2.Dashboards.Usage {
    public enum Request {}
}

extension DatadogContracts7.V2.Dashboards.Usage.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("filter[edited_before]")
        public var filterEditedBefore: String?
        @Named("filter[viewed_before]")
        public var filterViewedBefore: String?

        public init(pageLimit: Int64? = nil, pageOffset: Int64? = nil, filterEditedBefore: String? = nil, filterViewedBefore: String? = nil) {
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.filterEditedBefore = filterEditedBefore
            self.filterViewedBefore = filterViewedBefore
        }
    }
}
