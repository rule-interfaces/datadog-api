public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ArbitraryRule: ArbitraryRule.Interface, Sendable {
        public protocol Interface {
            var reorder: DatadogContracts6.V2.Cost.ArbitraryRule.Reorder { get }
            var status: DatadogContracts6.V2.Cost.ArbitraryRule.Status { get }
            func list() async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponseArray
            func create(_ request: DatadogContracts6.V2.Cost.ArbitraryRule.Request.Create) async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponse
            func get(ruleId: Int64) async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponse
            func update(ruleId: Int64, _ request: DatadogContracts6.V2.Cost.ArbitraryRule.Request.Update) async throws(Datadog.Failure) -> Datadog.ArbitraryRuleResponse
            func delete(ruleId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts6.V2.Cost.ArbitraryRule: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.ArbitraryRule.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/arbitrary_rule"
    }
}

extension DatadogContracts6.V2.Cost.ArbitraryRule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/arbitrary_rule"
        HTTP.Body.json(DatadogContracts6.V2.Cost.ArbitraryRule.Request.Create.self)
    }
}

extension DatadogContracts6.V2.Cost.ArbitraryRule.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/cost/arbitrary_rule/status")
        "api/v2/cost/arbitrary_rule"
        \.ruleId
    }
}

extension DatadogContracts6.V2.Cost.ArbitraryRule.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cost/arbitrary_rule"
        \.ruleId
        HTTP.Body.json(DatadogContracts6.V2.Cost.ArbitraryRule.Request.Update.self)
    }
}

extension DatadogContracts6.V2.Cost.ArbitraryRule.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/arbitrary_rule"
        \.ruleId
    }
}

extension DatadogContracts6.V2.Cost.ArbitraryRule {
    public enum Request {}
}

extension DatadogContracts6.V2.Cost.ArbitraryRule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ArbitraryCostUpsertRequestData?

        public init(data: Datadog.ArbitraryCostUpsertRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts6.V2.Cost.ArbitraryRule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ArbitraryCostUpsertRequestData?

        public init(data: Datadog.ArbitraryCostUpsertRequestData? = nil) {
            self.data = data
        }
    }
}
