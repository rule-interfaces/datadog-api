import Coder_Macros
public import Datadog_Types
public import Datadog_Types_6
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

extension DatadogContracts17.V2.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(roleId: String, _ query: DatadogContracts17.V2.Roles.Users.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.UsersResponse
            func create(roleId: String, _ request: DatadogContracts17.V2.Roles.Users.Request.Create) async throws(Datadog.Failure) -> Datadog.UsersResponse
            func delete(roleId: String, _ request: DatadogContracts17.V2.Roles.Users.Request.Delete) async throws(Datadog.Failure) -> Datadog.UsersResponse
        }
    }
}

extension DatadogContracts17.V2.Roles.Users: HTTP.Interface {}

extension DatadogContracts17.V2.Roles.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        \.roleId
        "users"
        HTTP.Query.form(DatadogContracts17.V2.Roles.Users.Request.ListQuery.self)
    }
}

extension DatadogContracts17.V2.Roles.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        \.roleId
        "users"
        HTTP.Body.json(DatadogContracts17.V2.Roles.Users.Request.Create.self)
    }
}

extension DatadogContracts17.V2.Roles.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/roles"
        \.roleId
        "users"
        HTTP.Body.json(DatadogContracts17.V2.Roles.Users.Request.Delete.self)
    }
}

extension DatadogContracts17.V2.Roles.Users {
    public enum Request {}
}

extension DatadogContracts17.V2.Roles.Users.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filter: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
        }
    }
}

extension DatadogContracts17.V2.Roles.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToUserData

        public init(data: Datadog.RelationshipToUserData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.Roles.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToUserData

        public init(data: Datadog.RelationshipToUserData) {
            self.data = data
        }
    }
}
