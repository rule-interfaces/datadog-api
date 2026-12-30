public import Coder
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_9
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts4.V2.Budgets.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.Budgets.Instances.Reset.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceResponse
        }
    }
}

extension DatadogContracts4.V2.Budgets.Instances.Reset: HTTP.Interface {}

extension DatadogContracts4.V2.Budgets.Instances.Reset.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "instances/reset"
        HTTP.Body.json(DatadogContracts4.V2.Budgets.Instances.Reset.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts4.V2.Budgets.Instances.Reset {
    public enum RequestValues {}
}

extension DatadogContracts4.V2.Budgets.Instances.Reset.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetInstanceResetData

        public init(data: Datadog.AiGatewayBudgetInstanceResetData) {
            self.data = data
        }
    }
}
