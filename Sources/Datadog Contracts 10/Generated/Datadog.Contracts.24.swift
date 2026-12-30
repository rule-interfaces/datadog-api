public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_12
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
    public struct NotificationTemplates: NotificationTemplates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplateArray
            func create(_ request: DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplate
            func get(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplate
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.UpdateQuery,
                _ request: DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentNotificationTemplate
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/notification-templates"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/notification-templates"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/notification-templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.GetQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/notification-templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/notification-templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request.DeleteQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[incident-type]")
        public var filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var include: String?

        public init(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, include: String? = nil) {
            self.filterIncidentType = filterIncidentType
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentNotificationTemplateCreateData

        public init(data: Datadog.IncidentNotificationTemplateCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentNotificationTemplateUpdateData

        public init(data: Datadog.IncidentNotificationTemplateUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.NotificationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}
