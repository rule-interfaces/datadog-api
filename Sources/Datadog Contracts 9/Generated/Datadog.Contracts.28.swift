public import Coder
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_13
public import Datadog_Types_17
public import Datadog_Types_20
public import Datadog_Types_22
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

extension DatadogContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forms: Forms.Interface, Sendable {
        public protocol Interface {
            var createAndPublish: DatadogContracts9.V2.Forms.CreateAndPublish { get }
            var versions: DatadogContracts9.V2.Forms.Versions { get }
            func list() async throws(Datadog.Failure) -> Datadog.FormsResponse
            func create(_ request: DatadogContracts9.V2.Forms.Request.Create) async throws(Datadog.Failure) -> Datadog.FormResponse
            func get(formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts9.V2.Forms.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.FormResponse
            func update(formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts9.V2.Forms.Request.Update) async throws(Datadog.Failure) -> Datadog.FormResponse
            func delete(formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.DeleteFormResponse
            func clone(formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts9.V2.Forms.Request.Clone) async throws(Datadog.Failure) -> Datadog.FormResponse
            func publish(formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts9.V2.Forms.Request.Publish) async throws(Datadog.Failure) -> Datadog.FormPublicationResponse
        }
    }
}

extension DatadogContracts9.V2.Forms: HTTP.Interface {}

extension DatadogContracts9.V2.Forms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/forms"
    }
}

extension DatadogContracts9.V2.Forms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/forms"
        HTTP.Body.json(DatadogContracts9.V2.Forms.Request.Create.self)
    }
}

extension DatadogContracts9.V2.Forms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts9.V2.Forms.Request.GetQuery.self)
    }
}

extension DatadogContracts9.V2.Forms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts9.V2.Forms.Request.Update.self)
    }
}

extension DatadogContracts9.V2.Forms.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts9.V2.Forms.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "clone"
        HTTP.Body.json(DatadogContracts9.V2.Forms.Request.Clone.self)
    }
}

extension DatadogContracts9.V2.Forms.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/forms"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "publish"
        HTTP.Body.json(DatadogContracts9.V2.Forms.Request.Publish.self)
    }
}

extension DatadogContracts9.V2.Forms {
    public enum Request {}
}

extension DatadogContracts9.V2.Forms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateFormData

        public init(data: Datadog.CreateFormData) {
            self.data = data
        }
    }
}

extension DatadogContracts9.V2.Forms.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}

extension DatadogContracts9.V2.Forms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateFormData

        public init(data: Datadog.UpdateFormData) {
            self.data = data
        }
    }
}

extension DatadogContracts9.V2.Forms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloneFormData

        public init(data: Datadog.CloneFormData) {
            self.data = data
        }
    }
}

extension DatadogContracts9.V2.Forms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publish: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PublishFormData

        public init(data: Datadog.PublishFormData) {
            self.data = data
        }
    }
}
