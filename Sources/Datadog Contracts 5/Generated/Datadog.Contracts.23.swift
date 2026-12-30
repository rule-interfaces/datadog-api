import Coder_Macros
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CasesValue: CasesValue.Interface, Sendable {
        public protocol Interface {
            var aggregate: DatadogContracts5.V2.CasesValue.Aggregate { get }
            var bulk: DatadogContracts5.V2.CasesValue.Bulk { get }
            var count: DatadogContracts5.V2.CasesValue.Count { get }
            var link: DatadogContracts5.V2.CasesValue.Link { get }
            var projects: DatadogContracts5.V2.CasesValue.Projects { get }
            var types: DatadogContracts5.V2.CasesValue.Types { get }
            var views: DatadogContracts5.V2.CasesValue.Views { get }
            var comment: DatadogContracts5.V2.CasesValue.Comment { get }
            var customAttributes: DatadogContracts5.V2.CasesValue.CustomAttributes { get }
            var insights: DatadogContracts5.V2.CasesValue.Insights { get }
            var relationships: DatadogContracts5.V2.CasesValue.Relationships { get }
            var timelines: DatadogContracts5.V2.CasesValue.Timelines { get }
            var watchers: DatadogContracts5.V2.CasesValue.Watchers { get }
            func list(_ query: DatadogContracts5.V2.CasesValue.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CasesResponse
            func create(_ request: DatadogContracts5.V2.CasesValue.Request.Create) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func get(caseId: String) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func archive(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Archive) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func assign(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Assign) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func attributes(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Attributes) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func description(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Description) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func dueDate(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.DueDate) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func priority(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Priority) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func resolvedReason(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.ResolvedReason) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func status(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Status) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func title(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Title) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func unarchive(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Unarchive) async throws(Datadog.Failure) -> Datadog.CaseResponse
            func unassign(caseId: String, _ request: DatadogContracts5.V2.CasesValue.Request.Unassign) async throws(Datadog.Failure) -> Datadog.CaseResponse
        }
    }
}

extension DatadogContracts5.V2.CasesValue: HTTP.Interface {}

extension DatadogContracts5.V2.CasesValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cases"
        HTTP.Query.form(DatadogContracts5.V2.CasesValue.Request.ListQuery.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Create.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/cases/count", "api/v2/cases/link", "api/v2/cases/projects", "api/v2/cases/types", "api/v2/cases/views")
        "api/v2/cases"
        \.caseId
    }
}

extension DatadogContracts5.V2.CasesValue.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "archive"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Archive.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Assign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "assign"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Assign.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Attributes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "attributes"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Attributes.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Description: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "description"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Description.self)
    }
}

extension DatadogContracts5.V2.CasesValue.DueDate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "due_date"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.DueDate.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Priority: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "priority"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Priority.self)
    }
}

extension DatadogContracts5.V2.CasesValue.ResolvedReason: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "resolved_reason"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.ResolvedReason.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Status: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "status"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Status.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Title: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "title"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Title.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "unarchive"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Unarchive.self)
    }
}

extension DatadogContracts5.V2.CasesValue.Unassign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cases"
        \.caseId
        "unassign"
        HTTP.Body.json(DatadogContracts5.V2.CasesValue.Request.Unassign.self)
    }
}

extension DatadogContracts5.V2.CasesValue {
    public enum Request {}
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("sort[field]")
        public var sortField: DatadogContracts5.V2.CasesValue.Request.ListQuery.SortField?
        public var filter: String?
        @Named("sort[asc]")
        public var sortAsc: Bool?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sortField: DatadogContracts5.V2.CasesValue.Request.ListQuery.SortField? = nil, filter: String? = nil, sortAsc: Bool? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sortField = sortField
            self.filter = filter
            self.sortAsc = sortAsc
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseCreate

        public init(data: Datadog.CaseCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archive: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseEmpty

        public init(data: Datadog.CaseEmpty) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseAssign

        public init(data: Datadog.CaseAssign) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateAttributes

        public init(data: Datadog.CaseUpdateAttributes) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Description: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateDescription

        public init(data: Datadog.CaseUpdateDescription) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateDueDate

        public init(data: Datadog.CaseUpdateDueDate) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Priority: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdatePriority

        public init(data: Datadog.CaseUpdatePriority) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedReason: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateResolvedReason

        public init(data: Datadog.CaseUpdateResolvedReason) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateStatus

        public init(data: Datadog.CaseUpdateStatus) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Title: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseUpdateTitle

        public init(data: Datadog.CaseUpdateTitle) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unarchive: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseEmpty

        public init(data: Datadog.CaseEmpty) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unassign: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseEmpty

        public init(data: Datadog.CaseEmpty) {
            self.data = data
        }
    }
}

extension DatadogContracts5.V2.CasesValue.Request.ListQuery.SortField {
    public var description: String { rawValue }
}

extension DatadogContracts5.V2.CasesValue.Request.ListQuery {
    public enum SortField: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case priority
        case status
    }
}
