import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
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

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var templates: DatadogContracts17.V2.Roles.Templates { get }
            var permissions: DatadogContracts17.V2.Roles.Permissions { get }
            var users: DatadogContracts17.V2.Roles.Users { get }
            func list(_ query: DatadogContracts17.V2.Roles.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.RolesResponse
            func create(_ request: DatadogContracts17.V2.Roles.Request.Create) async throws(Datadog.Failure) -> Datadog.RoleCreateResponse
            func get(roleId: String) async throws(Datadog.Failure) -> Datadog.RoleResponse
            func update(roleId: String, _ request: DatadogContracts17.V2.Roles.Request.Update) async throws(Datadog.Failure) -> Datadog.RoleUpdateResponse
            func delete(roleId: String) async throws(Datadog.Failure)
            func clone(roleId: String, _ request: DatadogContracts17.V2.Roles.Request.Clone) async throws(Datadog.Failure) -> Datadog.RoleResponse
        }
    }
}

extension DatadogContracts17.V2.Roles: HTTP.Interface {}

extension DatadogContracts17.V2.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/roles"
        HTTP.Query.form(DatadogContracts17.V2.Roles.Request.ListQuery.self)
    }
}

extension DatadogContracts17.V2.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        HTTP.Body.json(DatadogContracts17.V2.Roles.Request.Create.self)
    }
}

extension DatadogContracts17.V2.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/roles/templates")
        "api/v2/roles"
        \.roleId
    }
}

extension DatadogContracts17.V2.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/roles"
        \.roleId
        HTTP.Body.json(DatadogContracts17.V2.Roles.Request.Update.self)
    }
}

extension DatadogContracts17.V2.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/roles"
        \.roleId
    }
}

extension DatadogContracts17.V2.Roles.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/roles"
        \.roleId
        "clone"
        HTTP.Body.json(DatadogContracts17.V2.Roles.Request.Clone.self)
    }
}

extension DatadogContracts17.V2.Roles {
    public enum Request {}
}

extension DatadogContracts17.V2.Roles.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?
        @Named("filter[id]")
        public var filterId: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filter: String? = nil, filterId: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.filterId = filterId
        }
    }
}

extension DatadogContracts17.V2.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RoleCreateData

        public init(data: Datadog.RoleCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RoleUpdateData

        public init(data: Datadog.RoleUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clone: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RoleClone

        public init(data: Datadog.RoleClone) {
            self.data = data
        }
    }
}
