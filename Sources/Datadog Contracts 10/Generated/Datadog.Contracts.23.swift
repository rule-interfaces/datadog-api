public import Coder
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_24
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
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

extension DatadogContracts10.V2.Incidents.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationRules: NotificationRules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRuleArray
            func create(_ request: DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRule
            func get(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRule
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.ReplaceQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.IncidentNotificationRule
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/notification-rules"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/notification-rules"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/notification-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/incidents/config/notification-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.Replace.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/notification-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationRules.Request.DeleteQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentNotificationRuleCreateData

        public init(data: Datadog.IncidentNotificationRuleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentNotificationRuleUpdateData

        public init(data: Datadog.IncidentNotificationRuleUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationRules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}
