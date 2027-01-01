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

extension DatadogContracts1.V2.Budgets.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Capacity: Capacity.Interface, Sendable {
        public protocol Interface {
            func create(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts1.V2.Budgets.Instances.Capacity.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceResponse
        }
    }
}

extension DatadogContracts1.V2.Budgets.Instances.Capacity: HTTP.Interface {}

extension DatadogContracts1.V2.Budgets.Instances.Capacity.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "instances/capacity"
        HTTP.Body.json(DatadogContracts1.V2.Budgets.Instances.Capacity.Request.Create.self)
    }
}

extension DatadogContracts1.V2.Budgets.Instances.Capacity {
    public enum Request {}
}

extension DatadogContracts1.V2.Budgets.Instances.Capacity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetInstanceCapacityOverrideData

        public init(data: Datadog.AiGatewayBudgetInstanceCapacityOverrideData) {
            self.data = data
        }
    }
}
