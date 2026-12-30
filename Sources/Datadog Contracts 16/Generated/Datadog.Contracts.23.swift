import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Processes: Processes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.Processes.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ProcessSummariesResponse
        }
    }
}

extension DatadogContracts16.V2.Processes: HTTP.Interface {}

extension DatadogContracts16.V2.Processes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/processes"
        HTTP.Query.form(DatadogContracts16.V2.Processes.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.Processes {
    public enum Request {}
}

extension DatadogContracts16.V2.Processes.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var search: String?
        public var tags: String?
        public var from: Int64?
        public var to: Int64?
        @Named("page[limit]")
        public var pageLimit: Int32?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(search: String? = nil, tags: String? = nil, from: Int64? = nil, to: Int64? = nil, pageLimit: Int32? = nil, pageCursor: String? = nil) {
            self.search = search
            self.tags = tags
            self.from = from
            self.to = to
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
        }
    }
}
