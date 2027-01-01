public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRules: NotificationRules.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String) async throws(Datadog.Failure) -> Datadog.TeamNotificationRulesResponse
            func create(teamId: String, _ request: DatadogContracts13.V2.Team.NotificationRules.Request.Create) async throws(Datadog.Failure) -> Datadog.TeamNotificationRuleResponse
            func get(teamId: String, ruleId: String) async throws(Datadog.Failure) -> Datadog.TeamNotificationRuleResponse
            func update(teamId: String, ruleId: String, _ request: DatadogContracts13.V2.Team.NotificationRules.Request.Update) async throws(Datadog.Failure) -> Datadog.TeamNotificationRuleResponse
            func delete(teamId: String, ruleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Team.NotificationRules: HTTP.Interface {}

extension DatadogContracts13.V2.Team.NotificationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "notification-rules"
    }
}

extension DatadogContracts13.V2.Team.NotificationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team"
        \.teamId
        "notification-rules"
        HTTP.Body.json(DatadogContracts13.V2.Team.NotificationRules.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Team.NotificationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "notification-rules"
        \.ruleId
    }
}

extension DatadogContracts13.V2.Team.NotificationRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/team"
        \.teamId
        "notification-rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts13.V2.Team.NotificationRules.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Team.NotificationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/team"
        \.teamId
        "notification-rules"
        \.ruleId
    }
}

extension DatadogContracts13.V2.Team.NotificationRules {
    public enum Request {}
}

extension DatadogContracts13.V2.Team.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamNotificationRule

        public init(data: Datadog.TeamNotificationRule) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Team.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamNotificationRule

        public init(data: Datadog.TeamNotificationRule) {
            self.data = data
        }
    }
}
