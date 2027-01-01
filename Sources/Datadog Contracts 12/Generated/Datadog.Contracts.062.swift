public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_18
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
    public struct DegradationTemplates: DegradationTemplates.Interface, Sendable {
        public protocol Interface {
            func list(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.DegradationTemplateArray
            func create(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.CreateQuery,
                _ request: DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.DegradationTemplate
            func get(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.DegradationTemplate
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.UpdateQuery,
                _ request: DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.DegradationTemplate
            func delete(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates: HTTP.Interface {}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradation_templates"
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradation_templates"
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradation_templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.GetQuery.self)
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradation_templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.DegradationTemplates.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradation_templates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates {
    public enum Request {}
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateDegradationTemplateRequestData?

        public init(data: Datadog.CreateDegradationTemplateRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.DegradationTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchDegradationTemplateRequestData?

        public init(data: Datadog.PatchDegradationTemplateRequestData? = nil) {
            self.data = data
        }
    }
}
