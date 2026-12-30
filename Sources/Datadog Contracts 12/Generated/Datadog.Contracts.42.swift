public import Coder
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
import Form_IETF_RFC_4122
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

extension DatadogContracts12.V2.Integration.Servicenow {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Handles: Handles.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ServiceNowTemplatesResponse
            func create(_ request: DatadogContracts12.V2.Integration.Servicenow.Handles.Request.Create) async throws(Datadog.Failure) -> Datadog.ServiceNowTemplateResponse
            func get(templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ServiceNowTemplateResponse
            func replace(
                templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts12.V2.Integration.Servicenow.Handles.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ServiceNowTemplateResponse
            func delete(templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Servicenow.Handles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/servicenow/handles"
    }
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/servicenow/handles"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Servicenow.Handles.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/servicenow/handles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/integration/servicenow/handles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts12.V2.Integration.Servicenow.Handles.Request.Replace.self)
    }
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/servicenow/handles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceNowTemplateCreateRequestData

        public init(data: Datadog.ServiceNowTemplateCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Servicenow.Handles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceNowTemplateUpdateRequestData

        public init(data: Datadog.ServiceNowTemplateUpdateRequestData) {
            self.data = data
        }
    }
}
