public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Cost.Budget {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomForecast: CustomForecast.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: DatadogContracts2.V2.Cost.Budget.CustomForecast.Request.Replace) async throws(Datadog.Failure) -> Datadog.CustomForecastResponse
            func get(budgetId: String) async throws(Datadog.Failure) -> Datadog.CustomForecastResponse
            func delete(budgetId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Cost.Budget.CustomForecast: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.Budget.CustomForecast.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cost/budget/custom-forecast"
        HTTP.Body.json(DatadogContracts2.V2.Cost.Budget.CustomForecast.Request.Replace.self)
    }
}

extension DatadogContracts2.V2.Cost.Budget.CustomForecast.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/budget"
        \.budgetId
        "custom-forecast"
    }
}

extension DatadogContracts2.V2.Cost.Budget.CustomForecast.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/budget"
        \.budgetId
        "custom-forecast"
    }
}

extension DatadogContracts2.V2.Cost.Budget.CustomForecast {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.Budget.CustomForecast.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomForecastUpsertRequestData

        public init(data: Datadog.CustomForecastUpsertRequestData) {
            self.data = data
        }
    }
}
