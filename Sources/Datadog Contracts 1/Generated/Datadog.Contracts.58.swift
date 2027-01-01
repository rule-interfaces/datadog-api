public import Coder
public import Datadog_Types
public import Datadog_Types_15
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts1.V2.Budgets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CurrentPeriod: CurrentPeriod.Interface, Sendable {
        public protocol Interface {
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetPeriodResponse
        }
    }
}

extension DatadogContracts1.V2.Budgets.CurrentPeriod: HTTP.Interface {}

extension DatadogContracts1.V2.Budgets.CurrentPeriod.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "current-period"
    }
}
