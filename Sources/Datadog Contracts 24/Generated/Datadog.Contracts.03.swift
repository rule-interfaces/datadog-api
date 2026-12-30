public import Coder
public import Datadog_Types
public import Datadog_Types_22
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

extension DatadogContracts24.V1.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillableSummary: BillableSummary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts24.V1.Usage.BillableSummary.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.UsageBillableSummaryResponse
        }
    }
}

extension DatadogContracts24.V1.Usage.BillableSummary: HTTP.Interface {}

extension DatadogContracts24.V1.Usage.BillableSummary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage/billable-summary"
        HTTP.Query.form(DatadogContracts24.V1.Usage.BillableSummary.Request.GetQuery.self)
    }
}

extension DatadogContracts24.V1.Usage.BillableSummary {
    public enum Request {}
}

extension DatadogContracts24.V1.Usage.BillableSummary.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includeConnectedAccounts: Bool?

        public init(month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, includeConnectedAccounts: Bool? = nil) {
            self.month = month
            self.includeConnectedAccounts = includeConnectedAccounts
        }
    }
}
