public import Coder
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
    public struct EstimatedCost: EstimatedCost.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts21.V2.Usage.EstimatedCost.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostByOrgResponse
        }
    }
}

extension DatadogContracts21.V2.Usage.EstimatedCost: HTTP.Interface {}

extension DatadogContracts21.V2.Usage.EstimatedCost.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/estimated_cost"
        HTTP.Query.form(DatadogContracts21.V2.Usage.EstimatedCost.Request.ListQuery.self)
    }
}

extension DatadogContracts21.V2.Usage.EstimatedCost {
    public enum Request {}
}

extension DatadogContracts21.V2.Usage.EstimatedCost.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var view: String?
        public var startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var costAggregation: String?
        public var includeConnectedAccounts: Bool?

        public init(
            view: String? = nil,
            startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            costAggregation: String? = nil,
            includeConnectedAccounts: Bool? = nil
        ) {
            self.view = view
            self.startMonth = startMonth
            self.endMonth = endMonth
            self.startDate = startDate
            self.endDate = endDate
            self.costAggregation = costAggregation
            self.includeConnectedAccounts = includeConnectedAccounts
        }
    }
}
