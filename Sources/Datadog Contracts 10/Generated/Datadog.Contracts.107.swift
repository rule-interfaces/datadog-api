public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_18
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Vulnerabilities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRules: NotificationRules.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.NotificationRulesListResponse
            func create(_ request: DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Request.Create) async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse
            func update(id: String, _ request: DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Request.Update) async throws(Datadog.Failure) -> Datadog.NotificationRuleResponse
            func delete(id: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/vulnerabilities/notification_rules"
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/vulnerabilities/notification_rules"
        HTTP.Body.json(DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/vulnerabilities/notification_rules"
        \.id
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security/vulnerabilities/notification_rules"
        \.id
        HTTP.Body.json(DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security/vulnerabilities/notification_rules"
        \.id
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateNotificationRuleParametersData?

        public init(data: Datadog.CreateNotificationRuleParametersData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Vulnerabilities.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchNotificationRuleParametersData?

        public init(data: Datadog.PatchNotificationRuleParametersData? = nil) {
            self.data = data
        }
    }
}
