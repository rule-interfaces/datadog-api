import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts10.V2.IdentityProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(idpId: String, _ query: DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.UsersResponse
        }
    }
}

extension DatadogContracts10.V2.IdentityProviders.Users: HTTP.Interface {}

extension DatadogContracts10.V2.IdentityProviders.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/identity_providers"
        \.idpId
        "users"
        HTTP.Query.form(DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.IdentityProviders.Users {
    public enum Request {}
}

extension DatadogContracts10.V2.IdentityProviders.Users.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var sortDir: DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery.SortDir?
        public var filter: String?
        @Named("filter[status]")
        public var filterStatus: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: String? = nil,
            sortDir: DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery.SortDir? = nil,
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

extension DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery.SortDir {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.IdentityProviders.Users.Request.ListQuery {
    public enum SortDir: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
