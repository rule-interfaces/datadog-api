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

extension DatadogContracts21.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MonthlyResources: MonthlyResources.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MonthlyResourcesResponse
        }
    }
}

extension DatadogContracts21.V2.Usage.MonthlyResources: HTTP.Interface {}

extension DatadogContracts21.V2.Usage.MonthlyResources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/monthly_resources"
        HTTP.Query.form(DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.MonthlyResources {
    public enum Request {}
}

extension DatadogContracts21.V2.Usage.MonthlyResources.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[billing_dimension]")
        public var filterBillingDimension: String
        @Named("filter[month]")
        public var filterMonth: String
        @Named("filter[view]")
        public var filterView: DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery.FilterView
        @Named("filter[include_descendants]")
        public var filterIncludeDescendants: Bool?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[next_record_id]")
        public var pageNextRecordId: String?

        public init(
            filterBillingDimension: String,
            filterMonth: String,
            filterView: DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery.FilterView,
            filterIncludeDescendants: Bool? = nil,
            pageLimit: Int64? = nil,
            pageNextRecordId: String? = nil
        ) {
            self.filterBillingDimension = filterBillingDimension
            self.filterMonth = filterMonth
            self.filterView = filterView
            self.filterIncludeDescendants = filterIncludeDescendants
            self.pageLimit = pageLimit
            self.pageNextRecordId = pageNextRecordId
        }
    }
}

extension DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery.FilterView {
    public var description: String { rawValue }
}

extension DatadogContracts21.V2.Usage.MonthlyResources.Request.ListQuery {
    public enum FilterView: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case billable
        case all
    }
}
