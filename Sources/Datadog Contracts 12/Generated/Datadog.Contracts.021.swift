import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts12.V2.Spans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var search: DatadogContracts12.V2.Spans.Events.Search { get }
            func list(_ query: DatadogContracts12.V2.Spans.Events.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SpansListResponse
        }
    }
}

extension DatadogContracts12.V2.Spans.Events: HTTP.Interface {}

extension DatadogContracts12.V2.Spans.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/spans/events"
        HTTP.Query.form(DatadogContracts12.V2.Spans.Events.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Spans.Events {
    public enum Request {}
}

extension DatadogContracts12.V2.Spans.Events.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[from]")
        public var filterFrom: String?
        @Named("filter[to]")
        public var filterTo: String?
        public var sort: String?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int32?

        public init(filterQuery: String? = nil, filterFrom: String? = nil, filterTo: String? = nil, sort: String? = nil, pageCursor: String? = nil, pageLimit: Int32? = nil) {
            self.filterQuery = filterQuery
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.sort = sort
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}
