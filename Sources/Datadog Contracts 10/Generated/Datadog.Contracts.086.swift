import Coder_Macros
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

extension DatadogContracts10.V2.Security.Findings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRules: NotificationRules.Interface, Sendable {
        public protocol Interface {
            var preview: DatadogContracts10.V2.Security.Findings.NotificationRules.Preview { get }
            func list(_ query: DatadogContracts10.V2.Security.Findings.NotificationRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleListResponse
            func create(_ request: DatadogContracts10.V2.Security.Findings.NotificationRules.Request.Create) async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleResponse
            func get(notificationRuleId: String) async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleResponse
            func replace(
                notificationRuleId: String,
                _ request: DatadogContracts10.V2.Security.Findings.NotificationRules.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.FindingNotificationRuleResponse
            func delete(notificationRuleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/findings/notification_rules"
        HTTP.Query.form(DatadogContracts10.V2.Security.Findings.NotificationRules.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/notification_rules"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.NotificationRules.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/findings/notification_rules"
        \.notificationRuleId
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security/findings/notification_rules"
        \.notificationRuleId
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.NotificationRules.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security/findings/notification_rules"
        \.notificationRuleId
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateFindingNotificationRuleData

        public init(data: Datadog.CreateFindingNotificationRuleData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateFindingNotificationRuleData

        public init(data: Datadog.UpdateFindingNotificationRuleData) {
            self.data = data
        }
    }
}
