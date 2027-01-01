import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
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

extension DatadogContracts1.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts1.V2.ApiKeys.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.APIKeysResponse
            func create(_ request: DatadogContracts1.V2.ApiKeys.Request.Create) async throws(Datadog.Failure) -> Datadog.APIKeyResponse
            func get(apiKeyId: String, _ query: DatadogContracts1.V2.ApiKeys.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.APIKeyResponse
            func update(apiKeyId: String, _ request: DatadogContracts1.V2.ApiKeys.Request.Update) async throws(Datadog.Failure) -> Datadog.APIKeyResponse
            func delete(apiKeyId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.ApiKeys: HTTP.Interface {}

extension DatadogContracts1.V2.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/api_keys"
        HTTP.Query.form(DatadogContracts1.V2.ApiKeys.Request.ListQuery.self)
    }
}

extension DatadogContracts1.V2.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/api_keys"
        HTTP.Body.json(DatadogContracts1.V2.ApiKeys.Request.Create.self)
    }
}

extension DatadogContracts1.V2.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/api_keys"
        \.apiKeyId
        HTTP.Query.form(DatadogContracts1.V2.ApiKeys.Request.GetQuery.self)
    }
}

extension DatadogContracts1.V2.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/api_keys"
        \.apiKeyId
        HTTP.Body.json(DatadogContracts1.V2.ApiKeys.Request.Update.self)
    }
}

extension DatadogContracts1.V2.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/api_keys"
        \.apiKeyId
    }
}

extension DatadogContracts1.V2.ApiKeys {
    public enum Request {}
}

extension DatadogContracts1.V2.ApiKeys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        public var filter: String?
        @Named("filter[created_at][start]")
        public var filterCreatedAtStart: String?
        @Named("filter[created_at][end]")
        public var filterCreatedAtEnd: String?
        @Named("filter[modified_at][start]")
        public var filterModifiedAtStart: String?
        @Named("filter[modified_at][end]")
        public var filterModifiedAtEnd: String?
        public var include: String?
        @Named("filter[remote_config_read_enabled]")
        public var filterRemoteConfigReadEnabled: Bool?
        @Named("filter[category]")
        public var filterCategory: String?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            sort: String? = nil,
            filter: String? = nil,
            filterCreatedAtStart: String? = nil,
            filterCreatedAtEnd: String? = nil,
            filterModifiedAtStart: String? = nil,
            filterModifiedAtEnd: String? = nil,
            include: String? = nil,
            filterRemoteConfigReadEnabled: Bool? = nil,
            filterCategory: String? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filter = filter
            self.filterCreatedAtStart = filterCreatedAtStart
            self.filterCreatedAtEnd = filterCreatedAtEnd
            self.filterModifiedAtStart = filterModifiedAtStart
            self.filterModifiedAtEnd = filterModifiedAtEnd
            self.include = include
            self.filterRemoteConfigReadEnabled = filterRemoteConfigReadEnabled
            self.filterCategory = filterCategory
        }
    }
}

extension DatadogContracts1.V2.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.APIKeyCreateData

        public init(data: Datadog.APIKeyCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.ApiKeys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts1.V2.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.APIKeyUpdateData

        public init(data: Datadog.APIKeyUpdateData) {
            self.data = data
        }
    }
}
