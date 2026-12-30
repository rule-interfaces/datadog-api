import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalAccessTokens: PersonalAccessTokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.PersonalAccessTokens.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListPersonalAccessTokensResponse
            func create(_ request: DatadogContracts16.V2.PersonalAccessTokens.Request.Create) async throws(Datadog.Failure) -> Datadog.PersonalAccessTokenCreateResponse
            func get(tokenId: String, _ query: DatadogContracts16.V2.PersonalAccessTokens.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.PersonalAccessTokenResponse
            func update(tokenId: String, _ request: DatadogContracts16.V2.PersonalAccessTokens.Request.Update) async throws(Datadog.Failure) -> Datadog.UpdatedPersonalAccessTokenResponse
            func delete(tokenId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens: HTTP.Interface {}

extension DatadogContracts16.V2.PersonalAccessTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/personal_access_tokens"
        HTTP.Query.form(DatadogContracts16.V2.PersonalAccessTokens.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/personal_access_tokens"
        HTTP.Body.json(DatadogContracts16.V2.PersonalAccessTokens.Request.Create.self)
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/personal_access_tokens"
        \.tokenId
        HTTP.Query.form(DatadogContracts16.V2.PersonalAccessTokens.Request.GetQuery.self)
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/personal_access_tokens"
        \.tokenId
        HTTP.Body.json(DatadogContracts16.V2.PersonalAccessTokens.Request.Update.self)
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/personal_access_tokens"
        \.tokenId
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens {
    public enum Request {}
}

extension DatadogContracts16.V2.PersonalAccessTokens.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?
        @Named("filter[owned_by]")
        public var filterOwnedBy: [String]?
        @Named("filter[leaked]")
        public var filterLeaked: Bool?
        public var include: Datadog.Joined<String>?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: String? = nil,
            filter: String? = nil,
            filterOwnedBy: [String]? = nil,
            filterLeaked: Bool? = nil,
            include: Datadog.Joined<String>? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.filterOwnedBy = filterOwnedBy
            self.filterLeaked = filterLeaked
            self.include = include
        }
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PersonalAccessTokenCreateData

        public init(data: Datadog.PersonalAccessTokenCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: Datadog.Joined<String>?

        public init(include: Datadog.Joined<String>? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts16.V2.PersonalAccessTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PersonalAccessTokenUpdateData

        public init(data: Datadog.PersonalAccessTokenUpdateData) {
            self.data = data
        }
    }
}
