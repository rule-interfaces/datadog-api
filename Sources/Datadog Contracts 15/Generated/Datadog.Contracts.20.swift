public import Datadog_Types
public import Datadog_Types_18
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
    public struct Template: Template.Interface, Sendable {
        public protocol Interface {
            var validate: DatadogContracts15.V2.Monitor.Template.Validate { get }
            func list() async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateListResponse
            func create(_ request: DatadogContracts15.V2.Monitor.Template.Request.Create) async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateCreateResponse
            func get(templateId: String, _ query: DatadogContracts15.V2.Monitor.Template.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateResponse
            func replace(templateId: String, _ request: DatadogContracts15.V2.Monitor.Template.Request.Replace) async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateResponse
            func delete(templateId: String) async throws(Datadog.Failure)
            func validateTemplateId(templateId: String, _ request: DatadogContracts15.V2.Monitor.Template.Request.ValidateTemplateId) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.Monitor.Template: HTTP.Interface {}

extension DatadogContracts15.V2.Monitor.Template.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/monitor/template"
    }
}

extension DatadogContracts15.V2.Monitor.Template.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/monitor/template"
        HTTP.Body.json(DatadogContracts15.V2.Monitor.Template.Request.Create.self)
    }
}

extension DatadogContracts15.V2.Monitor.Template.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/monitor/template"
        \.templateId
        HTTP.Query.form(DatadogContracts15.V2.Monitor.Template.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V2.Monitor.Template.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/monitor/template"
        \.templateId
        HTTP.Body.json(DatadogContracts15.V2.Monitor.Template.Request.Replace.self)
    }
}

extension DatadogContracts15.V2.Monitor.Template.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/monitor/template"
        \.templateId
    }
}

extension DatadogContracts15.V2.Monitor.Template.ValidateTemplateId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/monitor/template"
        \.templateId
        "validate"
        HTTP.Body.json(DatadogContracts15.V2.Monitor.Template.Request.ValidateTemplateId.self)
    }
}

extension DatadogContracts15.V2.Monitor.Template {
    public enum Request {}
}

extension DatadogContracts15.V2.Monitor.Template.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorUserTemplateCreateData

        public init(data: Datadog.MonitorUserTemplateCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.Monitor.Template.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var withAllVersions: Bool?

        public init(withAllVersions: Bool? = nil) {
            self.withAllVersions = withAllVersions
        }
    }
}

extension DatadogContracts15.V2.Monitor.Template.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorUserTemplateUpdateData

        public init(data: Datadog.MonitorUserTemplateUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.Monitor.Template.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateTemplateId: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorUserTemplateUpdateData

        public init(data: Datadog.MonitorUserTemplateUpdateData) {
            self.data = data
        }
    }
}
