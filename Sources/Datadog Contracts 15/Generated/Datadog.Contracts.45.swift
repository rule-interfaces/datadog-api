import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_24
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

extension DatadogContracts15.V2.OnCall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.OnCall.Pages.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OnCallPagesResponse
            func create(_ request: DatadogContracts15.V2.OnCall.Pages.Request.Create) async throws(Datadog.Failure) -> Datadog.CreatePageResponse
            func get(pageId: String) async throws(Datadog.Failure) -> Datadog.OnCallPageResponse
            func acknowledge(pageId: String) async throws(Datadog.Failure)
            func comments(pageId: String, _ request: DatadogContracts15.V2.OnCall.Pages.Request.Comments) async throws(Datadog.Failure)
            func escalate(pageId: String) async throws(Datadog.Failure)
            func reroute(pageId: String, _ request: DatadogContracts15.V2.OnCall.Pages.Request.Reroute) async throws(Datadog.Failure)
            func resolve(pageId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.OnCall.Pages: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Pages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/pages"
        HTTP.Query.form(DatadogContracts15.V2.OnCall.Pages.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/pages"
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Pages.Request.Create.self)
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/pages"
        \.pageId
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Acknowledge: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/pages"
        \.pageId
        "acknowledge"
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Comments: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/pages"
        \.pageId
        "comments"
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Pages.Request.Comments.self)
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Escalate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/pages"
        \.pageId
        "escalate"
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Reroute: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/pages"
        \.pageId
        "reroute"
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Pages.Request.Reroute.self)
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Resolve: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/pages"
        \.pageId
        "resolve"
    }
}

extension DatadogContracts15.V2.OnCall.Pages {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Pages.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[query]")
        public var filterQuery: String?
        public var sort: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, filterQuery: String? = nil, sort: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterQuery = filterQuery
            self.sort = sort
        }
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreatePageRequestData?

        public init(data: Datadog.CreatePageRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comments: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateOnCallPageCommentRequestData

        public init(data: Datadog.CreateOnCallPageCommentRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts15.V2.OnCall.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reroute: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RerouteOnCallPageRequestData

        public init(data: Datadog.RerouteOnCallPageRequestData) {
            self.data = data
        }
    }
}
