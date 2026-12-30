public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts3.V2.Annotation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Page: Page.Interface, Sendable {
        public protocol Interface {
            func get(pageId: String, _ query: DatadogContracts3.V2.Annotation.Page.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.PageAnnotationsResponse
        }
    }
}

extension DatadogContracts3.V2.Annotation.Page: HTTP.Interface {}

extension DatadogContracts3.V2.Annotation.Page.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/annotation/page"
        \.pageId
        HTTP.Query.form(DatadogContracts3.V2.Annotation.Page.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.Annotation.Page {
    public enum Request {}
}

extension DatadogContracts3.V2.Annotation.Page.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var startTime: Int64
        public var endTime: Int64

        public init(startTime: Int64, endTime: Int64) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
