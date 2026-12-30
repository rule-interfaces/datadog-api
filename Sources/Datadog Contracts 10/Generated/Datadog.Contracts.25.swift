public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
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
    public struct PostmortemTemplates: PostmortemTemplates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.PostmortemTemplatesResponse
            func create(_ request: DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.Create) async throws(Datadog.Failure) -> Datadog.PostmortemTemplateResponse
            func get(templateId: String) async throws(Datadog.Failure) -> Datadog.PostmortemTemplateResponse
            func update(templateId: String, _ request: DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.Update) async throws(Datadog.Failure) -> Datadog.PostmortemTemplateResponse
            func delete(templateId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/postmortem-templates"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/postmortem-templates"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/postmortem-templates"
        \.templateId
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/postmortem-templates"
        \.templateId
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents/config/postmortem-templates"
        \.templateId
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[incident-type]")
        public var filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sort: String?

        public init(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, sort: String? = nil) {
            self.filterIncidentType = filterIncidentType
            self.sort = sort
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PostmortemTemplateDataRequest

        public init(data: Datadog.PostmortemTemplateDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.PostmortemTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PostmortemTemplateDataRequest

        public init(data: Datadog.PostmortemTemplateDataRequest) {
            self.data = data
        }
    }
}
