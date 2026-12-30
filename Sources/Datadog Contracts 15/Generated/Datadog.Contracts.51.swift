public import Datadog_Types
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

extension DatadogContracts15.V2.OnCall.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoutingRules: RoutingRules.Interface, Sendable {
        public protocol Interface {
            func get(teamId: String, _ query: DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.TeamRoutingRules
            func update(
                teamId: String,
                _ query: DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.UpdateQuery,
                _ request: DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.TeamRoutingRules
        }
    }
}

extension DatadogContracts15.V2.OnCall.Teams.RoutingRules: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Teams.RoutingRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/teams"
        \.teamId
        "routing-rules"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Teams.RoutingRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/on-call/teams"
        \.teamId
        "routing-rules"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request.Update.self)
    }
}

extension DatadogContracts15.V2.OnCall.Teams.RoutingRules {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Teams.RoutingRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamRoutingRulesRequestData?

        public init(data: Datadog.TeamRoutingRulesRequestData? = nil) {
            self.data = data
        }
    }
}
