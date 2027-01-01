public import Coder
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20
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

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Budgets: Budgets.Interface, Sendable {
        public protocol Interface {
            var currentPeriod: DatadogContracts1.V2.Budgets.CurrentPeriod { get }
            var instances: DatadogContracts1.V2.Budgets.Instances { get }
            func list() async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetListResponse
            func create(_ request: DatadogContracts1.V2.Budgets.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetResponse
            func update(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts1.V2.Budgets.Request.Update) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.Budgets: HTTP.Interface {}

extension DatadogContracts1.V2.Budgets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/budgets"
    }
}

extension DatadogContracts1.V2.Budgets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/budgets"
        HTTP.Body.json(DatadogContracts1.V2.Budgets.Request.Create.self)
    }
}

extension DatadogContracts1.V2.Budgets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts1.V2.Budgets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts1.V2.Budgets.Request.Update.self)
    }
}

extension DatadogContracts1.V2.Budgets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts1.V2.Budgets {
    public enum Request {}
}

extension DatadogContracts1.V2.Budgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetCreateData

        public init(data: Datadog.AiGatewayBudgetCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.Budgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetUpdateData

        public init(data: Datadog.AiGatewayBudgetUpdateData) {
            self.data = data
        }
    }
}
