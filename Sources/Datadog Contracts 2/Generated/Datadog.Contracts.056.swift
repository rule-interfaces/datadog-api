public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Budget: Budget.Interface, Sendable {
        public protocol Interface {
            var csv: DatadogContracts2.V2.Cost.Budget.Csv { get }
            var customForecast: DatadogContracts2.V2.Cost.Budget.CustomForecast { get }
            var validate: DatadogContracts2.V2.Cost.Budget.Validate { get }
            func update(_ request: DatadogContracts2.V2.Cost.Budget.Request.Update) async throws(Datadog.Failure) -> Datadog.BudgetWithEntries
            func get(budgetId: String, _ query: DatadogContracts2.V2.Cost.Budget.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.BudgetWithEntries
            func delete(budgetId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Cost.Budget: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.Budget.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cost/budget"
        HTTP.Body.json(DatadogContracts2.V2.Cost.Budget.Request.Update.self)
    }
}

extension DatadogContracts2.V2.Cost.Budget.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/budget"
        \.budgetId
        HTTP.Query.form(DatadogContracts2.V2.Cost.Budget.Request.GetQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.Budget.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/budget"
        \.budgetId
    }
}

extension DatadogContracts2.V2.Cost.Budget {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.Budget.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BudgetWithEntriesData?
        public var meta: Datadog.BudgetWithEntriesMeta?

        public init(data: Datadog.BudgetWithEntriesData? = nil, meta: Datadog.BudgetWithEntriesMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts2.V2.Cost.Budget.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var actual: Bool?
        public var forecast: Bool?
        public var start: Int64?
        public var end: Int64?

        public init(actual: Bool? = nil, forecast: Bool? = nil, start: Int64? = nil, end: Int64? = nil) {
            self.actual = actual
            self.forecast = forecast
            self.start = start
            self.end = end
        }
    }
}
