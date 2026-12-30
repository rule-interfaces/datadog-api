public import Datadog_Types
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

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notebooks: Notebooks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts23.V1.Notebooks.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.NotebooksResponse
            func create(_ request: DatadogContracts23.V1.Notebooks.Request.Create) async throws(Datadog.Failure) -> Datadog.NotebookResponse
            func get(notebookId: Int64) async throws(Datadog.Failure) -> Datadog.NotebookResponse
            func replace(notebookId: Int64, _ request: DatadogContracts23.V1.Notebooks.Request.Replace) async throws(Datadog.Failure) -> Datadog.NotebookResponse
            func delete(notebookId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts23.V1.Notebooks: HTTP.Interface {}

extension DatadogContracts23.V1.Notebooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/notebooks"
        HTTP.Query.form(DatadogContracts23.V1.Notebooks.Request.ListQuery.self)
    }
}

extension DatadogContracts23.V1.Notebooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/notebooks"
        HTTP.Body.json(DatadogContracts23.V1.Notebooks.Request.Create.self)
    }
}

extension DatadogContracts23.V1.Notebooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/notebooks"
        \.notebookId
    }
}

extension DatadogContracts23.V1.Notebooks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/notebooks"
        \.notebookId
        HTTP.Body.json(DatadogContracts23.V1.Notebooks.Request.Replace.self)
    }
}

extension DatadogContracts23.V1.Notebooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/notebooks"
        \.notebookId
    }
}

extension DatadogContracts23.V1.Notebooks {
    public enum Request {}
}

extension DatadogContracts23.V1.Notebooks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var authorHandle: String?
        public var excludeAuthorHandle: String?
        public var start: Int64?
        public var count: Int64?
        public var sortField: String?
        public var sortDir: String?
        public var query: String?
        public var includeCells: Bool?
        public var isTemplate: Bool?
        public var type: String?

        public init(
            authorHandle: String? = nil,
            excludeAuthorHandle: String? = nil,
            start: Int64? = nil,
            count: Int64? = nil,
            sortField: String? = nil,
            sortDir: String? = nil,
            query: String? = nil,
            includeCells: Bool? = nil,
            isTemplate: Bool? = nil,
            type: String? = nil
        ) {
            self.authorHandle = authorHandle
            self.excludeAuthorHandle = excludeAuthorHandle
            self.start = start
            self.count = count
            self.sortField = sortField
            self.sortDir = sortDir
            self.query = query
            self.includeCells = includeCells
            self.isTemplate = isTemplate
            self.type = type
        }
    }
}

extension DatadogContracts23.V1.Notebooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NotebookCreateData

        public init(data: Datadog.NotebookCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts23.V1.Notebooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NotebookUpdateData

        public init(data: Datadog.NotebookUpdateData) {
            self.data = data
        }
    }
}
