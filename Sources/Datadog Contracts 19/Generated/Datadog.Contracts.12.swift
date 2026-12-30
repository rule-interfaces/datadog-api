import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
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

extension DatadogContracts19.V2.ServiceAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessTokens: AccessTokens.Interface, Sendable {
        public protocol Interface {
            func list(serviceAccountId: String, _ query: DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListServiceAccessTokensResponse
            func create(
                serviceAccountId: String,
                _ request: DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.ServiceAccessTokenCreateResponse
            func get(
                serviceAccountId: String,
                tokenId: String,
                _ query: DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.ServiceAccessTokenResponse
            func update(
                serviceAccountId: String,
                tokenId: String,
                _ request: DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.UpdatedServiceAccessTokenResponse
            func delete(serviceAccountId: String, tokenId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens: HTTP.Interface {}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/service_accounts"
        \.serviceAccountId
        "access_tokens"
        HTTP.Query.form(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.ListQuery.self)
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/service_accounts"
        \.serviceAccountId
        "access_tokens"
        HTTP.Body.json(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.Create.self)
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/service_accounts"
        \.serviceAccountId
        "access_tokens"
        \.tokenId
        HTTP.Query.form(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.GetQuery.self)
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/service_accounts"
        \.serviceAccountId
        "access_tokens"
        \.tokenId
        HTTP.Body.json(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request.Update.self)
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/service_accounts"
        \.serviceAccountId
        "access_tokens"
        \.tokenId
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens {
    public enum Request {}
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?
        @Named("filter[leaked]")
        public var filterLeaked: Bool?
        public var include: Datadog.Joined<String>?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filter: String? = nil, filterLeaked: Bool? = nil, include: Datadog.Joined<String>? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.filterLeaked = filterLeaked
            self.include = include
        }
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceAccountAccessTokenCreateData

        public init(data: Datadog.ServiceAccountAccessTokenCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<String>?

        public init(include: Datadog.Joined<String>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts19.V2.ServiceAccounts.AccessTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceAccountAccessTokenUpdateData

        public init(data: Datadog.ServiceAccountAccessTokenUpdateData) {
            self.data = data
        }
    }
}
