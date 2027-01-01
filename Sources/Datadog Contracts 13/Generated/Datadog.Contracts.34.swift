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

extension DatadogContracts13.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAuthorizedClients: UserAuthorizedClients.Interface, Sendable {
        public protocol Interface {
            var client: DatadogContracts13.V2.UserAuthorizedClients.Client { get }
            func list(_ query: DatadogContracts13.V2.UserAuthorizedClients.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.UserAuthorizedClientsResponse
            func get(userAuthorizedClientId: String) async throws(Datadog.Failure) -> Datadog.UserAuthorizedClientResponse
            func delete(userAuthorizedClientId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.UserAuthorizedClients: HTTP.Interface {}

extension DatadogContracts13.V2.UserAuthorizedClients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/user_authorized_clients"
        HTTP.Query.form(DatadogContracts13.V2.UserAuthorizedClients.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.UserAuthorizedClients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/user_authorized_clients"
        \.userAuthorizedClientId
    }
}

extension DatadogContracts13.V2.UserAuthorizedClients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/user_authorized_clients"
        \.userAuthorizedClientId
    }
}

extension DatadogContracts13.V2.UserAuthorizedClients {
    public enum Request {}
}

extension DatadogContracts13.V2.UserAuthorizedClients.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var filter: String?
        @Named("filter[disabled]")
        public var filterDisabled: String?
        public var include: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, filter: String? = nil, filterDisabled: String? = nil, include: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filter = filter
            self.filterDisabled = filterDisabled
            self.include = include
        }
    }
}
