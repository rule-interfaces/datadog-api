public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_23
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

extension DatadogContracts15.V2.OnCall.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRules: NotificationRules.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListOnCallNotificationRulesResponse
            func create(userId: String, _ request: DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.Create) async throws(Datadog.Failure) -> Datadog.OnCallNotificationRule
            func get(userId: String, ruleId: String, _ query: DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.OnCallNotificationRule
            func update(
                userId: String,
                ruleId: String,
                _ query: DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.UpdateQuery,
                _ request: DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OnCallNotificationRule
            func delete(userId: String, ruleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/users"
        \.userId
        "notification-rules"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/users"
        \.userId
        "notification-rules"
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.Create.self)
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/users"
        \.userId
        "notification-rules"
        \.ruleId
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/on-call/users"
        \.userId
        "notification-rules"
        \.ruleId
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Users.NotificationRules.Request.Update.self)
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/on-call/users"
        \.userId
        "notification-rules"
        \.ruleId
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateOnCallNotificationRuleRequestData

        public init(data: Datadog.CreateOnCallNotificationRuleRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateOnCallNotificationRuleRequestData

        public init(data: Datadog.UpdateOnCallNotificationRuleRequestData) {
            self.data = data
        }
    }
}
