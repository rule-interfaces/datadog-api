import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts1.V2.CasesValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timelines: Timelines.Interface, Sendable {
        public protocol Interface {
            func list(caseId: String, _ query: DatadogContracts1.V2.CasesValue.Timelines.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TimelineResponse
        }
    }
}

extension DatadogContracts1.V2.CasesValue.Timelines: HTTP.Interface {}

extension DatadogContracts1.V2.CasesValue.Timelines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/cases/projects/{}", "api/v2/cases/views/{}")
        "api/v2/cases"
        \.caseId
        "timelines"
        HTTP.Query.form(DatadogContracts1.V2.CasesValue.Timelines.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.CasesValue.Timelines {
    public enum Request {}
}

extension DatadogContracts1.V2.CasesValue.Timelines.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("sort[ascending]")
        public var sortAscending: Bool?
        public var parentCellId: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sortAscending: Bool? = nil, parentCellId: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sortAscending = sortAscending
            self.parentCellId = parentCellId
        }
    }
}
