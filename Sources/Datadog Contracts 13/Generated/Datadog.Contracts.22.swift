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

extension DatadogContracts13.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HistoricalCost: HistoricalCost.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.Usage.HistoricalCost.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostByOrgResponse
        }
    }
}

extension DatadogContracts13.V2.Usage.HistoricalCost: HTTP.Interface {}

extension DatadogContracts13.V2.Usage.HistoricalCost.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usage/historical_cost"
        HTTP.Query.form(DatadogContracts13.V2.Usage.HistoricalCost.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Usage.HistoricalCost {
    public enum Request {}
}

extension DatadogContracts13.V2.Usage.HistoricalCost.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var view: String?
        public var endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includeConnectedAccounts: Bool?

        public init(startMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, view: String? = nil, endMonth: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, includeConnectedAccounts: Bool? = nil) {
            self.startMonth = startMonth
            self.view = view
            self.endMonth = endMonth
            self.includeConnectedAccounts = includeConnectedAccounts
        }
    }
}
