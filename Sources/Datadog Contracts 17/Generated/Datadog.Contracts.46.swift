public import Datadog_Types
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

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoutingRules: RoutingRules.Interface, Sendable {
        public protocol Interface {
            var deletion: DatadogContracts17.V2.RoutingRules.Deletion { get }
            var get: DatadogContracts17.V2.RoutingRules.Get { get }
            func list() async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleListResponse
            func create(_ request: DatadogContracts17.V2.RoutingRules.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleResponse
            func update(
                _ query: DatadogContracts17.V2.RoutingRules.Request.UpdateQuery,
                _ request: DatadogContracts17.V2.RoutingRules.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayRoutingRuleResponse
            func delete(_ query: DatadogContracts17.V2.RoutingRules.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.RoutingRules: HTTP.Interface {}

extension DatadogContracts17.V2.RoutingRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/routing-rules"
    }
}

extension DatadogContracts17.V2.RoutingRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/routing-rules"
        HTTP.Body.json(DatadogContracts17.V2.RoutingRules.Request.Create.self)
    }
}

extension DatadogContracts17.V2.RoutingRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/routing-rules"
        HTTP.Query.form(DatadogContracts17.V2.RoutingRules.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts17.V2.RoutingRules.Request.Update.self)
    }
}

extension DatadogContracts17.V2.RoutingRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/routing-rules"
        HTTP.Query.form(DatadogContracts17.V2.RoutingRules.Request.DeleteQuery.self)
    }
}

extension DatadogContracts17.V2.RoutingRules {
    public enum Request {}
}

extension DatadogContracts17.V2.RoutingRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayRoutingRuleCreateData

        public init(data: Datadog.AiGatewayRoutingRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RoutingRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}

extension DatadogContracts17.V2.RoutingRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayRoutingRuleReplaceData

        public init(data: Datadog.AiGatewayRoutingRuleReplaceData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.RoutingRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var slug: String
        public var force: Bool?

        public init(slug: String, force: Bool? = nil) {
            self.slug = slug
            self.force = force
        }
    }
}
