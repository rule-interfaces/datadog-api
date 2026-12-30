import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1.Spans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var search: DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search { get }
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.Spans.Events.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsSpansResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/spans/events"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.Spans.Events.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Spans.Events.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: String?
        @Named("filter[to]")
        public var filterTo: String?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[span_id]")
        public var filterSpanId: String?
        @Named("filter[trace_id]")
        public var filterTraceId: String?
        @Named("filter[span_kind]")
        public var filterSpanKind: String?
        @Named("filter[span_name]")
        public var filterSpanName: String?
        @Named("filter[ml_app]")
        public var filterMlApp: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?
        public var sort: String?
        public var includeAttachments: Bool?

        public init(
            filterFrom: String? = nil,
            filterTo: String? = nil,
            filterQuery: String? = nil,
            filterSpanId: String? = nil,
            filterTraceId: String? = nil,
            filterSpanKind: String? = nil,
            filterSpanName: String? = nil,
            filterMlApp: String? = nil,
            pageLimit: Int64? = nil,
            pageCursor: String? = nil,
            sort: String? = nil,
            includeAttachments: Bool? = nil
        ) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterQuery = filterQuery
            self.filterSpanId = filterSpanId
            self.filterTraceId = filterTraceId
            self.filterSpanKind = filterSpanKind
            self.filterSpanName = filterSpanName
            self.filterMlApp = filterMlApp
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
            self.sort = sort
            self.includeAttachments = includeAttachments
        }
    }
}
