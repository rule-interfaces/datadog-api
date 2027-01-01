public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.CasesValue.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRules: NotificationRules.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Datadog.Failure) -> Datadog.CaseNotificationRulesResponse
            func create(projectId: String, _ request: DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Request.Create) async throws(Datadog.Failure) -> Datadog.CaseNotificationRuleResponse
            func update(projectId: String, notificationRuleId: String, _ request: DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Request.Update) async throws(Datadog.Failure)
            func delete(projectId: String, notificationRuleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/projects"
        \.projectId
        "notification_rules"
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/projects"
        \.projectId
        "notification_rules"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Request.Create.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cases/projects"
        \.projectId
        "notification_rules"
        \.notificationRuleId
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Request.Update.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/projects"
        \.projectId
        "notification_rules"
        \.notificationRuleId
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseNotificationRuleCreate

        public init(data: Datadog.CaseNotificationRuleCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Projects.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseNotificationRuleUpdate

        public init(data: Datadog.CaseNotificationRuleUpdate) {
            self.data = data
        }
    }
}
