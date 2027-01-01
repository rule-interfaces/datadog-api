import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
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

extension DatadogContracts3.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downtime: Downtime.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.Downtime.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListDowntimesResponse
            func create(_ request: DatadogContracts3.V2.Downtime.Request.Create) async throws(Datadog.Failure) -> Datadog.DowntimeResponse
            func get(downtimeId: String, _ query: DatadogContracts3.V2.Downtime.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.DowntimeResponse
            func update(downtimeId: String, _ request: DatadogContracts3.V2.Downtime.Request.Update) async throws(Datadog.Failure) -> Datadog.DowntimeResponse
            func delete(downtimeId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Downtime: HTTP.Interface {}

extension DatadogContracts3.V2.Downtime.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/downtime"
        HTTP.Query.form(DatadogContracts3.V2.Downtime.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Downtime.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/downtime"
        HTTP.Body.json(DatadogContracts3.V2.Downtime.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Downtime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/downtime"
        \.downtimeId
        HTTP.Query.form(DatadogContracts3.V2.Downtime.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.Downtime.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/downtime"
        \.downtimeId
        HTTP.Body.json(DatadogContracts3.V2.Downtime.Request.Update.self)
    }
}

extension DatadogContracts3.V2.Downtime.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/downtime"
        \.downtimeId
    }
}

extension DatadogContracts3.V2.Downtime {
    public enum Request {}
}

extension DatadogContracts3.V2.Downtime.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var currentOnly: Bool?
        public var include: String?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(currentOnly: Bool? = nil, include: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil) {
            self.currentOnly = currentOnly
            self.include = include
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts3.V2.Downtime.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DowntimeCreateRequestData

        public init(data: Datadog.DowntimeCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Downtime.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?
        public var withRunAs: Bool?

        public init(include: String? = nil, withRunAs: Bool? = nil) {
            self.include = include
            self.withRunAs = withRunAs
        }
    }
}

extension DatadogContracts3.V2.Downtime.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DowntimeUpdateRequestData

        public init(data: Datadog.DowntimeUpdateRequestData) {
            self.data = data
        }
    }
}
