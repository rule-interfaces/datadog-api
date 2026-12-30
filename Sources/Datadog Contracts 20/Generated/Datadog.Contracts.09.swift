public import Coder
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_20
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

extension DatadogContracts20.V2.Statuspages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Components: Components.Interface, Sendable {
        public protocol Interface {
            func list(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Components.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.StatusPagesComponentArray
            func create(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Components.Request.CreateQuery,
                _ request: DatadogContracts20.V2.Statuspages.Components.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.StatusPagesComponent
            func get(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                componentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Components.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.StatusPagesComponent
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                componentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts20.V2.Statuspages.Components.Request.UpdateQuery,
                _ request: DatadogContracts20.V2.Statuspages.Components.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.StatusPagesComponent
            func delete(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, componentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Components: HTTP.Interface {}

extension DatadogContracts20.V2.Statuspages.Components.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "components"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Components.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "components"
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Components.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.Components.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "components"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Components.Request.GetQuery.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "components"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts20.V2.Statuspages.Components.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts20.V2.Statuspages.Components.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "components"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts20.V2.Statuspages.Components {
    public enum Request {}
}

extension DatadogContracts20.V2.Statuspages.Components.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateComponentRequestData?

        public init(data: Datadog.CreateComponentRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts20.V2.Statuspages.Components.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchComponentRequestData?

        public init(data: Datadog.PatchComponentRequestData? = nil) {
            self.data = data
        }
    }
}
