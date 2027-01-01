public import Coder
public import Datadog_Types
public import Datadog_Types_15
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension DatadogContracts1.V2.Budgets.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts1.V2.Budgets.Instances.Summary.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstancesSummaryResponse
        }
    }
}

extension DatadogContracts1.V2.Budgets.Instances.Summary: HTTP.Interface {}

extension DatadogContracts1.V2.Budgets.Instances.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "instances/summary"
        HTTP.Query.form(DatadogContracts1.V2.Budgets.Instances.Summary.Request.GetQuery.self)
    }
}

extension DatadogContracts1.V2.Budgets.Instances.Summary {
    public enum Request {}
}

extension DatadogContracts1.V2.Budgets.Instances.Summary.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var splitDim: [String]?

        public init(window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, splitDim: [String]? = nil) {
            self.window = window
            self.splitDim = splitDim
        }
    }
}
