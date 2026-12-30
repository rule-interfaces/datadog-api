import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_22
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

extension DatadogContracts21.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var identityProviders: DatadogContracts21.V2.Users.IdentityProviders { get }
            var invitations: DatadogContracts21.V2.Users.Invitations { get }
            var orgs: DatadogContracts21.V2.Users.Orgs { get }
            var permissions: DatadogContracts21.V2.Users.Permissions { get }
            var relationships: DatadogContracts21.V2.Users.Relationships { get }
            var memberships: DatadogContracts21.V2.Users.Memberships { get }
            func list(_ query: DatadogContracts21.V2.Users.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.UsersResponse
            func create(_ request: DatadogContracts21.V2.Users.Request.Create) async throws(Datadog.Failure) -> Datadog.UserResponse
            func get(userId: String) async throws(Datadog.Failure) -> Datadog.UserResponse
            func update(userId: String, _ request: DatadogContracts21.V2.Users.Request.Update) async throws(Datadog.Failure) -> Datadog.UserResponse
            func delete(userId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Users: HTTP.Interface {}

extension DatadogContracts21.V2.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        HTTP.Query.form(DatadogContracts21.V2.Users.Request.ListQuery.self)
    }
}

extension DatadogContracts21.V2.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        HTTP.Body.json(DatadogContracts21.V2.Users.Request.Create.self)
    }
}

extension DatadogContracts21.V2.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.userId
    }
}

extension DatadogContracts21.V2.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/users"
        \.userId
        HTTP.Body.json(DatadogContracts21.V2.Users.Request.Update.self)
    }
}

extension DatadogContracts21.V2.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/users"
        \.userId
    }
}

extension DatadogContracts21.V2.Users {
    public enum Request {}
}

extension DatadogContracts21.V2.Users.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var sortDir: DatadogContracts21.V2.Users.Request.ListQuery.SortDir?
        public var filter: String?
        @Named("filter[status]")
        public var filterStatus: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: String? = nil,
            sortDir: DatadogContracts21.V2.Users.Request.ListQuery.SortDir? = nil,
            filter: String? = nil,
            filterStatus: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.sortDir = sortDir
            self.filter = filter
            self.filterStatus = filterStatus
        }
    }
}

extension DatadogContracts21.V2.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserCreateData

        public init(data: Datadog.UserCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts21.V2.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserUpdateData

        public init(data: Datadog.UserUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts21.V2.Users.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension DatadogContracts21.V2.Users.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
