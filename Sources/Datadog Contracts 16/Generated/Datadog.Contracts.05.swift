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

extension DatadogContracts16.V2.OrgAuthorizedClients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAuthorizedClients: UserAuthorizedClients.Interface, Sendable {
        public protocol Interface {
            func list(
                orgAuthorizedClientId: String,
                _ query: DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.UserAuthorizedClientsResponse
            func delete(orgAuthorizedClientId: String, userAuthorizedClientId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients: HTTP.Interface {}

extension DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_authorized_clients"
        \.orgAuthorizedClientId
        "user_authorized_clients"
        HTTP.Query.form(DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_authorized_clients"
        \.orgAuthorizedClientId
        "user_authorized_clients"
        \.userAuthorizedClientId
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery.Sort?
        @Named("filter[disabled]")
        public var filterDisabled: String?
        @Named("filter[user][name]")
        public var filterUserName: String?
        @Named("filter[user][email]")
        public var filterUserEmail: String?
        @Named("filter[user][disabled]")
        public var filterUserDisabled: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery.Sort? = nil,
            filterDisabled: String? = nil,
            filterUserName: String? = nil,
            filterUserEmail: String? = nil,
            filterUserDisabled: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filterDisabled = filterDisabled
            self.filterUserName = filterUserName
            self.filterUserEmail = filterUserEmail
            self.filterUserDisabled = filterUserDisabled
        }
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case userName = "user.name"
        case userEmail = "user.email"
        case oauth2ClientName = "oauth2_client.name"
    }
}
