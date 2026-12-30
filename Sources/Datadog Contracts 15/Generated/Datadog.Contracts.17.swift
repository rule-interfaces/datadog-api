public import Datadog_Types
public import Datadog_Types_21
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

extension DatadogContracts15.V2.Monitor {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRule: NotificationRule.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.Monitor.NotificationRule.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleListResponse
            func create(_ request: DatadogContracts15.V2.Monitor.NotificationRule.Request.Create) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleResponse
            func get(ruleId: String, _ query: DatadogContracts15.V2.Monitor.NotificationRule.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleResponse
            func update(ruleId: String, _ request: DatadogContracts15.V2.Monitor.NotificationRule.Request.Update) async throws(Datadog.Failure) -> Datadog.MonitorNotificationRuleResponse
            func delete(ruleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule: HTTP.Interface {}

extension DatadogContracts15.V2.Monitor.NotificationRule.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/monitor/notification_rule"
        HTTP.Query.form(DatadogContracts15.V2.Monitor.NotificationRule.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/monitor/notification_rule"
        HTTP.Body.json(DatadogContracts15.V2.Monitor.NotificationRule.Request.Create.self)
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/monitor/notification_rule"
        \.ruleId
        HTTP.Query.form(DatadogContracts15.V2.Monitor.NotificationRule.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/monitor/notification_rule"
        \.ruleId
        HTTP.Body.json(DatadogContracts15.V2.Monitor.NotificationRule.Request.Update.self)
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/monitor/notification_rule"
        \.ruleId
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule {
    public enum Request {}
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var page: Int32?
        public var perPage: Int32?
        public var sort: String?
        public var filters: String?
        public var include: String?

        public init(page: Int32? = nil, perPage: Int32? = nil, sort: String? = nil, filters: String? = nil, include: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.sort = sort
            self.filters = filters
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorNotificationRuleCreateRequestData

        public init(data: Datadog.MonitorNotificationRuleCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts15.V2.Monitor.NotificationRule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorNotificationRuleUpdateRequestData

        public init(data: Datadog.MonitorNotificationRuleUpdateRequestData) {
            self.data = data
        }
    }
}
