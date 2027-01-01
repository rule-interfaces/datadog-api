public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_22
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

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts1.V2.CasesValue.Views.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CaseViewsResponse
            func create(_ request: DatadogContracts1.V2.CasesValue.Views.Request.Create) async throws(Datadog.Failure) -> Datadog.CaseViewResponse
            func get(viewId: String) async throws(Datadog.Failure) -> Datadog.CaseViewResponse
            func update(viewId: String, _ request: DatadogContracts1.V2.CasesValue.Views.Request.Update) async throws(Datadog.Failure) -> Datadog.CaseViewResponse
            func delete(viewId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Views: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Views.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/views"
        HTTP.Query.form(DatadogContracts1.V2.CasesValue.Views.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Views.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases/views"
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Views.Request.Create.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Views.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases/views"
        \.viewId
    }
}

extension DatadogContracts1.V2.CasesValue.Views.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cases/views"
        \.viewId
        HTTP.Body.json(DatadogContracts1.V2.CasesValue.Views.Request.Update.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Views.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cases/views"
        \.viewId
    }
}

extension DatadogContracts1.V2.CasesValue.Views {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Views.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var projectId: String

        public init(projectId: String) {
            self.projectId = projectId
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseViewCreate

        public init(data: Datadog.CaseViewCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseViewUpdate

        public init(data: Datadog.CaseViewUpdate) {
            self.data = data
        }
    }
}
