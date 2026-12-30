public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.Cost.Budget {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts6.V2.Cost.Budget.Validate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.BudgetValidationResponse
        }
    }
}

extension DatadogContracts6.V2.Cost.Budget.Validate: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.Budget.Validate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/budget/validate"
        HTTP.Body.json(DatadogContracts6.V2.Cost.Budget.Validate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts6.V2.Cost.Budget.Validate {
    public enum RequestValues {}
}

extension DatadogContracts6.V2.Cost.Budget.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BudgetValidationRequestData?

        public init(data: Datadog.BudgetValidationRequestData? = nil) {
            self.data = data
        }
    }
}
