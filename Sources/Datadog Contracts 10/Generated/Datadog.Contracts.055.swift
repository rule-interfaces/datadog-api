import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_9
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

extension DatadogContracts10.V2.Seats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts10.V2.Seats.Users.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SeatUserDataArray
            func create(_ request: DatadogContracts10.V2.Seats.Users.Request.Create) async throws(Datadog.Failure) -> Datadog.AssignSeatsUserResponse
            func delete(_ request: DatadogContracts10.V2.Seats.Users.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Seats.Users: HTTP.Interface {}

extension DatadogContracts10.V2.Seats.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/seats/users"
        HTTP.Query.form(DatadogContracts10.V2.Seats.Users.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Seats.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/seats/users"
        HTTP.Body.json(DatadogContracts10.V2.Seats.Users.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Seats.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/seats/users"
        HTTP.Body.json(DatadogContracts10.V2.Seats.Users.Request.Delete.self)
    }
}

extension DatadogContracts10.V2.Seats.Users {
    public enum Request {}
}

extension DatadogContracts10.V2.Seats.Users.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var productCode: String
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(productCode: String, pageLimit: Int64? = nil, pageCursor: String? = nil) {
            self.productCode = productCode
            self.pageLimit = pageLimit
            self.pageCursor = pageCursor
        }
    }
}

extension DatadogContracts10.V2.Seats.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AssignSeatsUserRequestData?

        public init(data: Datadog.AssignSeatsUserRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Seats.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UnassignSeatsUserRequestData?

        public init(data: Datadog.UnassignSeatsUserRequestData? = nil) {
            self.data = data
        }
    }
}
