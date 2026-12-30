import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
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

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var config: DatadogContracts8.V2.Events.Config { get }
            var search: DatadogContracts8.V2.Events.Search { get }
            func list(_ query: DatadogContracts8.V2.Events.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.EventsListResponse
            func create(_ request: DatadogContracts8.V2.Events.Request.Create) async throws(Datadog.Failure) -> Datadog.EventCreateResponsePayload
            func get(eventId: String) async throws(Datadog.Failure) -> Datadog.V2EventResponse
        }
    }
}

extension DatadogContracts8.V2.Events: HTTP.Interface {}

extension DatadogContracts8.V2.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events"
        HTTP.Query.form(DatadogContracts8.V2.Events.Request.ListQuery.self)
    }
}

extension DatadogContracts8.V2.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/events"
        HTTP.Body.json(DatadogContracts8.V2.Events.Request.Create.self)
        HTTP.Target.Host("event-management-intake.{site}", from: "api.{site}")
    }
}

extension DatadogContracts8.V2.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/events"
        \.eventId
    }
}

extension DatadogContracts8.V2.Events {
    public enum Request {}
}

extension DatadogContracts8.V2.Events.Request {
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

extension DatadogContracts8.V2.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EventCreateRequest

        public init(data: Datadog.EventCreateRequest) {
            self.data = data
        }
    }
}
