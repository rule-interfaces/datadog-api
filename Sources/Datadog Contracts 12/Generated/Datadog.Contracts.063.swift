public import Coder
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_13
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

extension DatadogContracts12.V2.Statuspages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MaintenanceTemplates: MaintenanceTemplates.Interface, Sendable {
        public protocol Interface {
            func list(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplateArray
            func create(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.CreateQuery,
                _ request: DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplate
            func get(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplate
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.UpdateQuery,
                _ request: DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.MaintenanceTemplate
            func delete(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates: HTTP.Interface {}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenance_templates"
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenance_templates"
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenance_templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.GetQuery.self)
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenance_templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "maintenance_templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates {
    public enum Request {}
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateMaintenanceTemplateRequestData?

        public init(data: Datadog.CreateMaintenanceTemplateRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchMaintenanceTemplateRequestData?

        public init(data: Datadog.PatchMaintenanceTemplateRequestData? = nil) {
            self.data = data
        }
    }
}
