import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_23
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgAuthorizedClients: OrgAuthorizedClients.Interface, Sendable {
        public protocol Interface {
            var user: DatadogContracts16.V2.OrgAuthorizedClients.User { get }
            var userAuthorizedClients: DatadogContracts16.V2.OrgAuthorizedClients.UserAuthorizedClients { get }
            func list(_ query: DatadogContracts16.V2.OrgAuthorizedClients.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.OrgAuthorizedClientsResponse
            func get(orgAuthorizedClientId: String, _ query: DatadogContracts16.V2.OrgAuthorizedClients.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.OrgAuthorizedClientResponse
            func update(orgAuthorizedClientId: String, _ request: DatadogContracts16.V2.OrgAuthorizedClients.Request.Update) async throws(Datadog.Failure) -> Datadog.OrgAuthorizedClientResponse
            func delete(orgAuthorizedClientId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients: HTTP.Interface {}

extension DatadogContracts16.V2.OrgAuthorizedClients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_authorized_clients"
        HTTP.Query.form(DatadogContracts16.V2.OrgAuthorizedClients.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_authorized_clients"
        \.orgAuthorizedClientId
        HTTP.Query.form(DatadogContracts16.V2.OrgAuthorizedClients.Request.GetQuery.self)
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org_authorized_clients"
        \.orgAuthorizedClientId
        HTTP.Body.json(DatadogContracts16.V2.OrgAuthorizedClients.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/org_authorized_clients"
        \.orgAuthorizedClientId
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgAuthorizedClients.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?
        @Named("filter[oauth2_client][name]")
        public var filterOauth2ClientName: String?
        @Named("filter[disabled]")
        public var filterDisabled: String?
        public var include: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: String? = nil,
            filter: String? = nil,
            filterOauth2ClientName: String? = nil,
            filterDisabled: String? = nil,
            include: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.filterOauth2ClientName = filterOauth2ClientName
            self.filterDisabled = filterDisabled
            self.include = include
        }
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?
        @Named("filter[user_authorized_clients][disabled]")
        public var filterUserAuthorizedClientsDisabled: String?
        @Named("filter[user_authorized_clients][user][disabled]")
        public var filterUserAuthorizedClientsUserDisabled: String?

        public init(include: String? = nil, filterUserAuthorizedClientsDisabled: String? = nil, filterUserAuthorizedClientsUserDisabled: String? = nil) {
            self.include = include
            self.filterUserAuthorizedClientsDisabled = filterUserAuthorizedClientsDisabled
            self.filterUserAuthorizedClientsUserDisabled = filterUserAuthorizedClientsUserDisabled
        }
    }
}

extension DatadogContracts16.V2.OrgAuthorizedClients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgAuthorizedClientUpdateData

        public init(data: Datadog.OrgAuthorizedClientUpdateData) {
            self.data = data
        }
    }
}
