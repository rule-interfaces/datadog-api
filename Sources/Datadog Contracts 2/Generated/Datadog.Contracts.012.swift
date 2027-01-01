public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts2.V2.Ci.Pipelines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var search: DatadogContracts2.V2.Ci.Pipelines.Events.Search { get }
            func list(_ query: DatadogContracts2.V2.Ci.Pipelines.Events.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CIAppPipelineEventsResponse
        }
    }
}

extension DatadogContracts2.V2.Ci.Pipelines.Events: HTTP.Interface {}

extension DatadogContracts2.V2.Ci.Pipelines.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ci/pipelines/events"
        HTTP.Query.form(DatadogContracts2.V2.Ci.Pipelines.Events.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Ci.Pipelines.Events {
    public enum Request {}
}

extension DatadogContracts2.V2.Ci.Pipelines.Events.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sort: String?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("page[limit]")
        public var pageLimit: Int32?

        public init(
            filterQuery: String? = nil,
            filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sort: String? = nil,
            pageCursor: String? = nil,
            pageLimit: Int32? = nil
        ) {
            self.filterQuery = filterQuery
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.sort = sort
            self.pageCursor = pageCursor
            self.pageLimit = pageLimit
        }
    }
}
