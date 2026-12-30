public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9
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

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Annotation: Annotation.Interface, Sendable {
        public protocol Interface {
            var page: DatadogContracts3.V2.Annotation.Page { get }
            func list(_ query: DatadogContracts3.V2.Annotation.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AnnotationsResponse
            func create(_ request: DatadogContracts3.V2.Annotation.Request.Create) async throws(Datadog.Failure) -> Datadog.AnnotationResponse
            func replace(annotationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts3.V2.Annotation.Request.Replace) async throws(Datadog.Failure) -> Datadog.AnnotationResponse
            func delete(annotationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Annotation: HTTP.Interface {}

extension DatadogContracts3.V2.Annotation.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/annotation"
        HTTP.Query.form(DatadogContracts3.V2.Annotation.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Annotation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/annotation"
        HTTP.Body.json(DatadogContracts3.V2.Annotation.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Annotation.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/annotation"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts3.V2.Annotation.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.Annotation.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/annotation"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts3.V2.Annotation {
    public enum Request {}
}

extension DatadogContracts3.V2.Annotation.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var pageId: String
        public var startTime: Int64
        public var endTime: Int64
        public var widgetId: String?

        public init(pageId: String, startTime: Int64, endTime: Int64, widgetId: String? = nil) {
            self.pageId = pageId
            self.startTime = startTime
            self.endTime = endTime
            self.widgetId = widgetId
        }
    }
}

extension DatadogContracts3.V2.Annotation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnnotationRequestData

        public init(data: Datadog.AnnotationRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Annotation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnnotationRequestData

        public init(data: Datadog.AnnotationRequestData) {
            self.data = data
        }
    }
}
