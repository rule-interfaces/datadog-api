public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_20
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts21.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingDimensionMapping: BillingDimensionMapping.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts21.V2.Usage.BillingDimensionMapping.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.BillingDimensionsMappingResponse
        }
    }
}

extension DatadogContracts21.V2.Usage.BillingDimensionMapping: HTTP.Interface {}

extension DatadogContracts21.V2.Usage.BillingDimensionMapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/billing_dimension_mapping"
        HTTP.Query.form(DatadogContracts21.V2.Usage.BillingDimensionMapping.Request.ListQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.BillingDimensionMapping {
    public enum Request {}
}

extension DatadogContracts21.V2.Usage.BillingDimensionMapping.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[month]")
        public var filterMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[view]")
        public var filterView: String?

        public init(filterMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, filterView: String? = nil) {
            self.filterMonth = filterMonth
            self.filterView = filterView
        }
    }
}
